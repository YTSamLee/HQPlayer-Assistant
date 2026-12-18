#!/usr/bin/env bash
#
# HQPlayer Assistant (HQPA) - Linux uninstaller
#
# Usage:
#   chmod +x uninstall-hqpa-linux.sh
#   sudo ./uninstall-hqpa-linux.sh
#
# Option 1 (default): remove the service and HQPA executable(s), but preserve
#                     configuration, database, playlists, and other user data.
# Option 2:           remove the service and the entire /opt/hqpa directory.
# Option 3:           cancel without making changes.

set -Eeuo pipefail

INSTALL_DIR="/opt/hqpa"
SERVICE_NAME="hqpa.service"
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}"

log()  { printf '[HQPA] %s\n' "$*"; }
warn() { printf '[HQPA] WARNING: %s\n' "$*" >&2; }
die()  { printf '[HQPA] ERROR: %s\n' "$*" >&2; exit 1; }

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_PATH="${SCRIPT_DIR}/$(basename -- "${BASH_SOURCE[0]}")"

if [[ "${EUID}" -ne 0 ]]; then
    command -v sudo >/dev/null 2>&1 || die "sudo is required. Run: sudo $SCRIPT_PATH"
    exec sudo -E bash "$SCRIPT_PATH" "$@"
fi

command -v systemctl >/dev/null 2>&1 || die "systemctl was not found."
[[ -d /run/systemd/system ]] || die "systemd is not running."
[[ "$INSTALL_DIR" == "/opt/hqpa" ]] || die "Unexpected installation path; refusing to continue."
[[ ! -L "$INSTALL_DIR" ]] || die "$INSTALL_DIR is a symbolic link. Refusing to modify it."

printf '\nHQPlayer Assistant Linux Uninstaller\n'
printf 'Installation directory: %s\n' "$INSTALL_DIR"
printf 'Systemd service:        %s\n\n' "$SERVICE_NAME"

printf 'Choose what to remove:\n'
printf '  1) Remove HQPA service and executable(s); keep configuration and user data (default)\n'
printf '  2) Remove the service and the entire %s directory, including all data\n' "$INSTALL_DIR"
printf '  3) Cancel without making changes\n\n'

read -r -p "Selection [1]: " choice
choice="${choice:-1}"

case "$choice" in
    1)
        REMOVE_ALL="no"
        ;;
    2)
        printf '\n'
        warn "This permanently deletes all files under $INSTALL_DIR, including:"
        printf '  - hqpa.env and other configuration files\n'
        printf '  - locallibrary.db and other databases\n'
        printf '  - PlaylistFiles and playlists\n'
        printf '  - All remaining files in the installation directory\n\n'
        read -r -p "Type 'DELETE /opt/hqpa' to confirm complete removal: " confirmation
        [[ "$confirmation" == "DELETE /opt/hqpa" ]] || {
            log "Confirmation did not match. No changes were made."
            exit 0
        }
        REMOVE_ALL="yes"
        ;;
    3)
        log "Cancelled. No changes were made."
        exit 0
        ;;
    *)
        die "Invalid selection. No changes were made."
        ;;
esac

# Stop and disable the service before removing its unit or program files.
if systemctl cat "$SERVICE_NAME" >/dev/null 2>&1; then
    if systemctl is-active --quiet "$SERVICE_NAME"; then
        log "Stopping ${SERVICE_NAME}..."
        systemctl stop "$SERVICE_NAME" || die "Could not stop ${SERVICE_NAME}; uninstall aborted."
    fi

    if systemctl is-enabled --quiet "$SERVICE_NAME"; then
        log "Disabling ${SERVICE_NAME}..."
        systemctl disable "$SERVICE_NAME" || die "Could not disable ${SERVICE_NAME}; uninstall aborted."
    fi
else
    log "No registered ${SERVICE_NAME} was found."
fi

if [[ -f "$SERVICE_FILE" || -L "$SERVICE_FILE" ]]; then
    rm -f -- "$SERVICE_FILE"
    log "Removed $SERVICE_FILE"
fi

systemctl daemon-reload
systemctl reset-failed "$SERVICE_NAME" >/dev/null 2>&1 || true

if [[ -d "$INSTALL_DIR" ]]; then
    if [[ "$REMOVE_ALL" == "yes" ]]; then
        rm -rf -- "$INSTALL_DIR"
        log "Removed the complete $INSTALL_DIR directory."
    else
        rm -f -- \
            "$INSTALL_DIR/hqpa-linux-x64" \
            "$INSTALL_DIR/hqpa-linux-arm64"
        log "Removed HQPA executable(s)."
        log "Preserved configuration, database, playlists, and all other files in $INSTALL_DIR."
    fi
else
    log "$INSTALL_DIR does not exist; no installation files to remove."
fi

printf '\n'
if systemctl cat "$SERVICE_NAME" >/dev/null 2>&1; then
    warn "A systemd unit with this name is still registered. Check: systemctl status $SERVICE_NAME"
else
    log "HQPA systemd service has been removed."
fi

if [[ -d "$INSTALL_DIR" ]]; then
    log "Remaining files are preserved at: $INSTALL_DIR"
else
    log "HQPA installation directory is absent."
fi

log "Uninstall operation finished."
