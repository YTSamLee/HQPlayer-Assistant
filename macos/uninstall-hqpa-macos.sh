#!/usr/bin/env bash
#
# HQPlayer Assistant (HQPA) - macOS ARM64 uninstaller
# File: uninstall-hqpa-macos.sh
#
# Usage:
#   chmod +x uninstall-hqpa-macos.sh
#   sudo ./uninstall-hqpa-macos.sh
#
# Option 1 (default): remove the LaunchDaemon and HQPA executable/launcher,
#                     but preserve configuration, databases, playlists, logs.
# Option 2:           remove the LaunchDaemon and the entire /opt/hqpa folder.
# Option 3:           cancel without making changes.

set -Eeuo pipefail

INSTALL_DIR="/opt/hqpa"
LABEL="com.hqpa.server"
PLIST_FILE="/Library/LaunchDaemons/${LABEL}.plist"
BINARY_NAME="hqpa-macos-arm64"
START_SCRIPT="${INSTALL_DIR}/hqpa-start.sh"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT_PATH="${SCRIPT_DIR}/$(basename -- "${BASH_SOURCE[0]}")"

log()  { printf '[HQPA] %s\n' "$*"; }
warn() { printf '[HQPA] WARNING: %s\n' "$*" >&2; }
die()  { printf '[HQPA] ERROR: %s\n' "$*" >&2; exit 1; }

if [[ "${EUID}" -ne 0 ]]; then
    command -v sudo >/dev/null 2>&1 || die "sudo is required. Run: sudo ${SCRIPT_PATH}"
    exec sudo -E /bin/bash "$SCRIPT_PATH" "$@"
fi

[[ "$(uname -s)" == "Darwin" ]] || die "This uninstaller is for macOS only."
command -v launchctl >/dev/null 2>&1 || die "launchctl was not found."
[[ ! -L "$INSTALL_DIR" ]] || die "$INSTALL_DIR is a symbolic link. Refusing to modify it."

printf '\nHQPlayer Assistant macOS Uninstaller\n'
printf 'Installation directory: %s\n' "$INSTALL_DIR"
printf 'LaunchDaemon:           %s\n\n' "$LABEL"

printf 'Choose what to remove:\n'
printf '  1) Remove LaunchDaemon and HQPA executable/launcher; keep configuration and user data (default)\n'
printf '  2) Remove LaunchDaemon and the entire %s directory, including all data\n' "$INSTALL_DIR"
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
        printf '  - hqpa.args and other configuration files\n'
        printf '  - locallibrary.db and other databases\n'
        printf '  - PlaylistFiles and playlists\n'
        printf '  - Logs and all remaining files in the installation directory\n\n'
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

# Unload the system LaunchDaemon before removing its plist or program files.
if launchctl print "system/${LABEL}" >/dev/null 2>&1; then
    log "Stopping LaunchDaemon..."
    launchctl bootout "system/${LABEL}" || die "Could not stop the HQPA LaunchDaemon; uninstall aborted."
else
    log "HQPA LaunchDaemon is not currently loaded."
fi

# Prevent the service from being enabled by a later bootstrap until the
# installer explicitly enables it again.
launchctl disable "system/${LABEL}" >/dev/null 2>&1 || true

if [[ -f "$PLIST_FILE" || -L "$PLIST_FILE" ]]; then
    rm -f -- "$PLIST_FILE"
    log "Removed $PLIST_FILE"
fi

if [[ -d "$INSTALL_DIR" ]]; then
    if [[ "$REMOVE_ALL" == "yes" ]]; then
        rm -rf -- "$INSTALL_DIR"
        log "Removed the complete $INSTALL_DIR directory."
    else
        rm -f -- \
            "$INSTALL_DIR/$BINARY_NAME" \
            "$START_SCRIPT"
        log "Removed HQPA executable and launcher."
        log "Preserved configuration, databases, playlists, logs, and other files in $INSTALL_DIR."
    fi
else
    log "$INSTALL_DIR does not exist; no installation files to remove."
fi

printf '\n'
if launchctl print "system/${LABEL}" >/dev/null 2>&1; then
    warn "The LaunchDaemon still appears loaded. Check it with: sudo launchctl print system/${LABEL}"
else
    log "HQPA LaunchDaemon has been unloaded."
fi

if [[ -f "$PLIST_FILE" ]]; then
    warn "LaunchDaemon plist still exists: $PLIST_FILE"
else
    log "LaunchDaemon plist has been removed."
fi

if [[ -d "$INSTALL_DIR" ]]; then
    log "Remaining files are preserved at: $INSTALL_DIR"
else
    log "HQPA installation directory is absent."
fi

log "Uninstall operation finished."
