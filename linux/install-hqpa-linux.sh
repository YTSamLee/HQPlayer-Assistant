#!/usr/bin/env bash
#
# HQPlayer Assistant (HQPA) - Linux installer (install-hqpa-linux.sh)
# Supports Linux x64 and Linux ARM64.
#
# Usage:
#   chmod +x install-hqpa-linux.sh
#   sudo ./install-hqpa-linux.sh
#
# The installer expects the matching archive beside this script:
#   hqpa-linux-x64.tar.gz
#   hqpa-linux-arm64.tar.gz
#
# Existing files in /opt/hqpa are never deleted. Only the HQPA executable
# is replaced. Startup arguments are stored in /opt/hqpa/hqpa.env.

set -Eeuo pipefail

INSTALL_DIR="/opt/hqpa"
SERVICE_NAME="hqpa.service"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}"
ENV_FILE="${INSTALL_DIR}/hqpa.env"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_PATH="${SCRIPT_DIR}/$(basename -- "${BASH_SOURCE[0]}")"

log()  { printf '[HQPA] %s\n' "$*"; }
warn() { printf '[HQPA] WARNING: %s\n' "$*" >&2; }
die()  { printf '[HQPA] ERROR: %s\n' "$*" >&2; exit 1; }

# Re-run with elevated privileges when necessary. SUDO_USER preserves the
# identity of the user who invoked sudo.
if [[ "${EUID}" -ne 0 ]]; then
    command -v sudo >/dev/null 2>&1 || die "sudo is required. Run: sudo $SCRIPT_PATH"
    exec sudo -E bash "$SCRIPT_PATH" "$@"
fi

INSTALL_USER="${SUDO_USER:-${HQPA_USER:-}}"
[[ -n "$INSTALL_USER" && "$INSTALL_USER" != "root" ]] || \
    die "Run this installer with sudo from the intended user, e.g. sudo ./install-hqpa-linux.sh. For a direct root session, set HQPA_USER=username."

getent passwd "$INSTALL_USER" >/dev/null 2>&1 || die "User '$INSTALL_USER' does not exist."

INSTALL_GROUP="$(id -gn "$INSTALL_USER")"
INSTALL_HOME="$(getent passwd "$INSTALL_USER" | cut -d: -f6)"
[[ -n "$INSTALL_HOME" ]] || die "Could not determine the home directory for '$INSTALL_USER'."

command -v systemctl >/dev/null 2>&1 || die "systemctl was not found. This installer requires systemd."
[[ -d /run/systemd/system ]] || die "systemd is not running. This installer requires a systemd-based Linux system."
command -v tar >/dev/null 2>&1 || die "tar is required."

# Detect platform and matching package.
case "$(uname -m)" in
    x86_64|amd64)
        ARCHIVE_NAME="hqpa-linux-x64.tar.gz"
        BINARY_NAME="hqpa-linux-x64"
        ;;
    aarch64|arm64)
        ARCHIVE_NAME="hqpa-linux-arm64.tar.gz"
        BINARY_NAME="hqpa-linux-arm64"
        ;;
    *)
        die "Unsupported Linux architecture: $(uname -m). Supported: x86_64 and aarch64."
        ;;
esac

ARCHIVE="${SCRIPT_DIR}/${ARCHIVE_NAME}"
[[ -f "$ARCHIVE" ]] || die "Package not found: $ARCHIVE"

# Validate the archive before stopping the currently running service.
tar -tzf "$ARCHIVE" >/dev/null 2>&1 || die "The package is not a valid .tar.gz archive: $ARCHIVE"

# HQPA release archives are packaged without a parent directory/path.
while IFS= read -r entry; do
    [[ -n "$entry" ]] || continue
    case "$entry" in
        /*|*/*|..)
            die "Unexpected archive path '$entry'. The Linux package must contain files without directory paths."
            ;;
    esac
done < <(tar -tzf "$ARCHIVE")

STAGE_DIR="$(mktemp -d)"
cleanup() {
    rm -rf -- "$STAGE_DIR"
}
trap cleanup EXIT

tar -xzf "$ARCHIVE" -C "$STAGE_DIR" --no-same-owner --no-same-permissions
[[ -f "${STAGE_DIR}/${BINARY_NAME}" && ! -L "${STAGE_DIR}/${BINARY_NAME}" ]] || \
    die "The package does not contain the expected executable: $BINARY_NAME"

# Do not follow an unexpected symlink at the installation directory.
[[ ! -L "$INSTALL_DIR" ]] || die "$INSTALL_DIR is a symbolic link. Please resolve this manually before installing."

log "Platform: $(uname -m)"
log "Package:  $ARCHIVE_NAME"
log "User:     $INSTALL_USER"
log "Target:   $INSTALL_DIR"

# Create the installation directory, retaining all existing content.
install -d -o "$INSTALL_USER" -g "$INSTALL_GROUP" -m 0755 "$INSTALL_DIR"

# Stop the previous service before replacing the executable.
if systemctl cat "$SERVICE_NAME" >/dev/null 2>&1; then
    log "Stopping existing ${SERVICE_NAME}..."
    systemctl stop "$SERVICE_NAME" || die "Could not stop the existing ${SERVICE_NAME}; installation aborted."
fi

# Replace only the executable. No existing configuration, database,
# playlists, or other files are removed.
log "Installing executable..."
install -o "$INSTALL_USER" -g "$INSTALL_GROUP" -m 0755 \
    "${STAGE_DIR}/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"

# Keep the installation tree accessible to the selected service user.
chown -R "${INSTALL_USER}:${INSTALL_GROUP}" "$INSTALL_DIR"
chmod 0755 "$INSTALL_DIR"

# Prompt for startup arguments only when no HQPA_ARGS entry exists.
# Existing arguments are retained during upgrades.
if [[ -f "$ENV_FILE" ]] && grep -qE '^[[:space:]]*HQPA_ARGS=' "$ENV_FILE"; then
    log "Existing startup arguments found; preserving $ENV_FILE."
else
    log "Configure HQPA startup arguments (press Enter to accept defaults)."

    prompt_value() {
        local prompt_text="$1"
        local default_value="$2"
        local value
        read -r -p "${prompt_text} [${default_value}]: " value
        printf '%s' "${value:-$default_value}"
    }

    valid_port() {
        [[ "$1" =~ ^[0-9]+$ ]] && (( 10#$1 >= 1 && 10#$1 <= 65535 ))
    }

    valid_address() {
        local value="$1"
        local port
        [[ "$value" =~ ^[A-Za-z0-9._-]+:[0-9]{1,5}$ || \
           "$value" =~ ^\[[0-9A-Fa-f:]+\]:[0-9]{1,5}$ ]] || return 1
        port="${value##*:}"
        (( 10#$port >= 1 && 10#$port <= 65535 ))
    }

    while :; do
        HTTP_PORT="$(prompt_value "HTTP port" "7777")"
        valid_port "$HTTP_PORT" && break
        warn "Invalid port. Enter a number from 1 to 65535."
    done

    while :; do
        JELLYFIN_MODE="$(prompt_value "Jellyfin URI mode (local/httpstream)" "local")"
        case "$JELLYFIN_MODE" in
            local|httpstream) break ;;
            *) warn "Enter local or httpstream." ;;
        esac
    done

    while :; do
        PLAY_TRANSPORT="$(prompt_value "HTTP play transport (add/upload)" "add")"
        case "$PLAY_TRANSPORT" in
            add|upload) break ;;
            *) warn "Enter add or upload." ;;
        esac
    done

    while :; do
        read -r -p "Roon Core Display address (IP:port, optional, e.g. 192.168.200.250:9330): " ROON_ADDRESS
        [[ -z "$ROON_ADDRESS" ]] && break
        valid_address "$ROON_ADDRESS" && break
        warn "Enter a valid host:port or [IPv6]:port, or leave blank."
    done

    while :; do
        read -r -p "Roon Extension Gateway address (IP:port, optional, e.g. 192.168.200.250:9333): " ROON_EXTENSION_ADDRESS
        [[ -z "$ROON_EXTENSION_ADDRESS" ]] && break
        valid_address "$ROON_EXTENSION_ADDRESS" && break
        warn "Enter a valid host:port or [IPv6]:port, or leave blank."
    done

    HQPA_ARGS="--port=${HTTP_PORT} --jellyfin-uri=${JELLYFIN_MODE} --http-playtransport=${PLAY_TRANSPORT}"
    [[ -n "$ROON_ADDRESS" ]] && HQPA_ARGS+=" --roon-address=${ROON_ADDRESS}"
    [[ -n "$ROON_EXTENSION_ADDRESS" ]] && HQPA_ARGS+=" --roon-extension-address=${ROON_EXTENSION_ADDRESS}"

    if [[ -f "$ENV_FILE" ]]; then
        printf '\nHQPA_ARGS="%s"\n' "$HQPA_ARGS" >> "$ENV_FILE"
    else
        printf 'HQPA_ARGS="%s"\n' "$HQPA_ARGS" > "$ENV_FILE"
    fi
    chown "$INSTALL_USER:$INSTALL_GROUP" "$ENV_FILE"
    chmod 0644 "$ENV_FILE"
fi

# Install/update the systemd unit. HQPA itself runs as the invoking user,
# never as root.
UNIT_TMP="$(mktemp)"
cat > "$UNIT_TMP" <<EOF
[Unit]
Description=HQPlayer Assistant
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=${INSTALL_USER}
Group=${INSTALL_GROUP}
WorkingDirectory=${INSTALL_DIR}
Environment=HOME=${INSTALL_HOME}
EnvironmentFile=-${ENV_FILE}
ExecStart=${INSTALL_DIR}/${BINARY_NAME} \$HQPA_ARGS
Restart=on-failure
RestartSec=5
KillSignal=SIGTERM
TimeoutStopSec=30
UMask=0022

[Install]
WantedBy=multi-user.target
EOF

install -o root -g root -m 0644 "$UNIT_TMP" "$SERVICE_FILE"
rm -f -- "$UNIT_TMP"

systemctl daemon-reload
systemctl enable "$SERVICE_NAME" >/dev/null

log "Starting ${SERVICE_NAME}..."
systemctl start "$SERVICE_NAME"

sleep 2
if systemctl is-active --quiet "$SERVICE_NAME"; then
    log "Installation completed successfully."
    printf '\n'
    printf 'HQPA service:  %s\n' "$(systemctl is-active "$SERVICE_NAME")"
    printf 'Install path:  %s\n' "$INSTALL_DIR"
    printf 'Run as user:   %s\n' "$INSTALL_USER"
    WEB_PORT="$(grep -oE -- '--port=[0-9]+' "$ENV_FILE" | tail -n1 | cut -d= -f2 || true)"
    WEB_PORT="${WEB_PORT:-7777}"
    printf 'Web interface: http://<Linux-IP>:%s\n' "$WEB_PORT"
    printf '\n'
    printf 'Service commands:\n'
    printf '  sudo systemctl status hqpa\n'
    printf '  sudo systemctl restart hqpa\n'
    printf '  sudo systemctl stop hqpa\n'
    printf '  sudo journalctl -u hqpa -f\n'
    printf '\n'
    printf 'Startup arguments: %s\n' "$ENV_FILE"
else
    warn "HQPA did not become active. Recent service logs:"
    journalctl -u "$SERVICE_NAME" -n 50 --no-pager || true
    exit 1
fi
