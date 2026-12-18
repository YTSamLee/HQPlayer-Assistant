#!/usr/bin/env bash
#
# HQPlayer Assistant (HQPA) - macOS ARM64 installer
# File: install-hqpa-macos.sh
#
# Keep this script and hqpa-macos-arm64.tar.gz in the same directory.
#
# Usage:
#   chmod +x install-hqpa-macos.sh
#   sudo ./install-hqpa-macos.sh
#
# HQPA is installed as a system LaunchDaemon (not a LaunchAgent), but the
# process runs as the user who invoked sudo, not as root.
#
# Existing files in /opt/hqpa are retained. The HQPA executable and the
# generated launcher are replaced. Existing startup arguments are preserved.

set -Eeuo pipefail

INSTALL_DIR="/opt/hqpa"
LABEL="com.hqpa.server"
PLIST_FILE="/Library/LaunchDaemons/${LABEL}.plist"
ARGS_FILE="${INSTALL_DIR}/hqpa.args"
START_SCRIPT="${INSTALL_DIR}/hqpa-start.sh"
LOG_DIR="${INSTALL_DIR}/logs"
STDOUT_LOG="${LOG_DIR}/hqpa.log"
STDERR_LOG="${LOG_DIR}/hqpa-error.log"
BINARY_NAME="hqpa-macos-arm64"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_PATH="${SCRIPT_DIR}/$(basename -- "${BASH_SOURCE[0]}")"
ARCHIVE="${SCRIPT_DIR}/hqpa-macos-arm64.tar.gz"

log()  { printf '[HQPA] %s\n' "$*"; }
warn() { printf '[HQPA] WARNING: %s\n' "$*" >&2; }
die()  { printf '[HQPA] ERROR: %s\n' "$*" >&2; exit 1; }

# Elevate only the installer. The LaunchDaemon itself runs as INSTALL_USER.
if [[ "${EUID}" -ne 0 ]]; then
    command -v sudo >/dev/null 2>&1 || die "sudo is required. Run: sudo ${SCRIPT_PATH}"
    exec sudo -E /bin/bash "$SCRIPT_PATH" "$@"
fi

[[ "$(uname -s)" == "Darwin" ]] || die "This installer is for macOS only."
[[ "$(uname -m)" == "arm64" ]] || die "This package supports macOS ARM64 only. Detected: $(uname -m)"
[[ -f "$ARCHIVE" ]] || die "Package not found beside the installer: $ARCHIVE"
[[ ! -L "$INSTALL_DIR" ]] || die "$INSTALL_DIR is a symbolic link. Resolve it manually before installing."

INSTALL_USER="${SUDO_USER:-${HQPA_USER:-}}"
[[ -n "$INSTALL_USER" && "$INSTALL_USER" != "root" ]] || \
    die "Run with sudo from the intended macOS user, e.g. sudo ./install-hqpa-macos.sh. For a direct root session, set HQPA_USER=username."

id "$INSTALL_USER" >/dev/null 2>&1 || die "User '$INSTALL_USER' does not exist."
INSTALL_GROUP="$(id -gn "$INSTALL_USER")"
INSTALL_HOME="$(dscl . -read "/Users/${INSTALL_USER}" NFSHomeDirectory 2>/dev/null | awk '{print $2}')"
[[ -n "$INSTALL_HOME" && -d "$INSTALL_HOME" ]] || die "Could not determine the home directory for '$INSTALL_USER'."

command -v launchctl >/dev/null 2>&1 || die "launchctl was not found."
command -v plutil >/dev/null 2>&1 || die "plutil was not found."
PLIST_BUDDY="/usr/libexec/PlistBuddy"
[[ -x "$PLIST_BUDDY" ]] || die "PlistBuddy was not found."
command -v tar >/dev/null 2>&1 || die "tar is required."

# Validate the archive before stopping the currently running daemon.
tar -tzf "$ARCHIVE" >/dev/null 2>&1 || die "Invalid .tar.gz archive: $ARCHIVE"
while IFS= read -r entry; do
    [[ -n "$entry" ]] || continue
    case "$entry" in
        /*|*/*|..)
            die "Unexpected archive path '$entry'. The macOS package must contain files without directory paths."
            ;;
    esac
done < <(tar -tzf "$ARCHIVE")

STAGE_DIR="$(mktemp -d)"
PLIST_TMP=""
cleanup() {
    rm -rf -- "$STAGE_DIR"
    [[ -z "$PLIST_TMP" ]] || rm -f -- "$PLIST_TMP"
}
trap cleanup EXIT

tar -xzf "$ARCHIVE" -C "$STAGE_DIR"
[[ -f "${STAGE_DIR}/${BINARY_NAME}" && ! -L "${STAGE_DIR}/${BINARY_NAME}" ]] || \
    die "The package does not contain the expected executable: $BINARY_NAME"

log "Platform: macOS $(sw_vers -productVersion) ARM64"
log "Package:  $(basename "$ARCHIVE")"
log "User:     $INSTALL_USER"
log "Group:    $INSTALL_GROUP"
log "Target:   $INSTALL_DIR"
log "Service:  system LaunchDaemon (${LABEL})"

# Create the installation directory. Do not clear or recreate it.
install -d -o "$INSTALL_USER" -g "$INSTALL_GROUP" -m 0755 "$INSTALL_DIR"
install -d -o "$INSTALL_USER" -g "$INSTALL_GROUP" -m 0755 "$LOG_DIR"

# Stop the existing daemon before replacing the program.
if launchctl print "system/${LABEL}" >/dev/null 2>&1; then
    log "Stopping existing LaunchDaemon..."
    launchctl bootout "system/${LABEL}" || die "Could not stop the existing LaunchDaemon; installation aborted."
fi

# Replace only the HQPA executable.
log "Installing executable..."
install -o "$INSTALL_USER" -g "$INSTALL_GROUP" -m 0755 \
    "${STAGE_DIR}/${BINARY_NAME}" "${INSTALL_DIR}/${BINARY_NAME}"

# Keep the installation tree writable by the account running HQPA. This is
# important for databases, playlists, and application-managed configuration.
# No files are deleted.
chown -R "${INSTALL_USER}:${INSTALL_GROUP}" "$INSTALL_DIR"
chmod 0755 "$INSTALL_DIR"
chmod 0755 "$LOG_DIR"

# Store arguments as one argument per line. The launcher reads them into a
# Bash array, avoiding eval and preserving argument boundaries.
if [[ -s "$ARGS_FILE" ]] && grep -q '[^[:space:]]' "$ARGS_FILE"; then
    log "Existing startup arguments found; preserving $ARGS_FILE."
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

    {
        printf '%s\n' "--port=${HTTP_PORT}"
        printf '%s\n' "--jellyfin-uri=${JELLYFIN_MODE}"
        printf '%s\n' "--http-playtransport=${PLAY_TRANSPORT}"
        [[ -z "$ROON_ADDRESS" ]] || printf '%s\n' "--roon-address=${ROON_ADDRESS}"
        [[ -z "$ROON_EXTENSION_ADDRESS" ]] || printf '%s\n' "--roon-extension-address=${ROON_EXTENSION_ADDRESS}"
    } > "$ARGS_FILE"

    chown "$INSTALL_USER:$INSTALL_GROUP" "$ARGS_FILE"
    chmod 0644 "$ARGS_FILE"
fi

# Launcher executes HQPA as the LaunchDaemon's UserName, not as root.
cat > "$START_SCRIPT" <<'LAUNCHER'
#!/bin/bash
set -euo pipefail

APP_DIR="/opt/hqpa"
APP="${APP_DIR}/hqpa-macos-arm64"
ARGS_FILE="${APP_DIR}/hqpa.args"

args=()
if [[ -f "$ARGS_FILE" ]]; then
    while IFS= read -r arg || [[ -n "$arg" ]]; do
        [[ -n "$arg" ]] && args+=("$arg")
    done < "$ARGS_FILE"
fi

exec "$APP" "${args[@]}"
LAUNCHER

chown "$INSTALL_USER:$INSTALL_GROUP" "$START_SCRIPT"
chmod 0755 "$START_SCRIPT"

# Generate a system-wide LaunchDaemon plist. The daemon runs as INSTALL_USER.
PLIST_TMP="$(mktemp)"
plutil -create xml1 "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :Label string ${LABEL}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :ProgramArguments array" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :ProgramArguments:0 string /bin/bash" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :ProgramArguments:1 string ${START_SCRIPT}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :RunAtLoad bool true" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :KeepAlive bool true" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :UserName string ${INSTALL_USER}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :GroupName string ${INSTALL_GROUP}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :WorkingDirectory string ${INSTALL_DIR}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :StandardOutPath string ${STDOUT_LOG}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :StandardErrorPath string ${STDERR_LOG}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :EnvironmentVariables dict" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :EnvironmentVariables:HOME string ${INSTALL_HOME}" "$PLIST_TMP"
"$PLIST_BUDDY" -c "Add :EnvironmentVariables:PATH string /opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin" "$PLIST_TMP"

plutil -lint "$PLIST_TMP" >/dev/null || die "Generated LaunchDaemon plist is invalid."
install -o root -g wheel -m 0644 "$PLIST_TMP" "$PLIST_FILE"
PLIST_TMP=""

# Clear any previous disabled override, then load and start the daemon.
launchctl enable "system/${LABEL}"
launchctl bootstrap system "$PLIST_FILE" || die "Could not load the HQPA LaunchDaemon."
launchctl kickstart -k "system/${LABEL}" || die "Could not start the HQPA LaunchDaemon."

sleep 2
if launchctl print "system/${LABEL}" >/dev/null 2>&1; then
    log "Installation completed. LaunchDaemon is loaded."
    printf '\n'
    printf 'Install path:  %s\n' "$INSTALL_DIR"
    printf 'Run as user:   %s\n' "$INSTALL_USER"
    printf 'Service mode:  system LaunchDaemon (not LaunchAgent)\n'
    WEB_PORT="$(sed -n 's/^--port=//p' "$ARGS_FILE" | head -n 1)"
    WEB_PORT="${WEB_PORT:-7777}"
    printf 'Web interface: http://<Mac-IP>:%s\n' "$WEB_PORT"
    printf '\n'
    printf 'Service commands:\n'
    printf '  sudo launchctl print system/%s\n' "$LABEL"
    printf '  sudo launchctl kickstart -k system/%s\n' "$LABEL"
    printf '  sudo launchctl bootout system/%s\n' "$LABEL"
    printf '\n'
    printf 'Startup arguments: %s\n' "$ARGS_FILE"
    printf 'Standard output:   %s\n' "$STDOUT_LOG"
    printf 'Standard error:    %s\n' "$STDERR_LOG"
else
    warn "The LaunchDaemon did not remain loaded. Recent logs:"
    tail -n 50 "$STDOUT_LOG" "$STDERR_LOG" 2>/dev/null || true
    exit 1
fi
