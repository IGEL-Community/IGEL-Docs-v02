#!/bin/bash
#set -x
#trap read debug

#
# Version: Sat Dec 19 08:34:38 AM MST 2026
# Add CUPS network printers
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-cupsnetworkprinters"

COUNT=1

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

if [ ! -e /usr/lib/cups/backend/snmp ]; then
  echo "ERROR: CUPS not installed. Please install CUPS app"
fi

# Printer(s) may be sleeping, so loop for some time trying to wake them

seconds=${1-60}
backend=/usr/lib/cups/backend/snmp

if [[ ! $seconds =~ ^[1-9][0-9]*$ || $# -gt 1 ]]; then
    echo "Usage: $0 [positive whole seconds]" >&2
    exit 2
fi
if [[ ! -x $backend ]]; then
    echo "Cannot execute $backend" >&2
    exit 2
fi

# One deadline covers every scan and the pauses between scans.
timeout -k 1s "${seconds}s" bash -c '
    while true; do
        exec 3< <(exec "$1")
        pid=$!
        while IFS= read -r line || [[ -n $line ]]; do
            if [[ $line =~ [^[:space:]] ]]; then
                printf "%s\n" "$line"
                kill "$pid" 2>/dev/null
                exit 0
            fi
        done <&3
        exec 3<&-
        wait "$pid"
        sleep 1
    done
' bash "$backend"
status=$?
if (( status == 124 )); then
    echo "No SNMP result within $seconds seconds." >&2
    exit "$status"
fi

# create network printers from /usr/lib/cups/backend/snmp
/usr/lib/cups/backend/snmp | while read LINE
  do
    URI=ipp://`echo "${LINE}" | awk --field-separator " " '{print $2}' | sed -e 's|^.*//||' -e 's|[:/].*||'`/ipp/print
    lpadmin -p wifiprinter${COUNT} -E -v $URI -m everywhere
    if [ ${COUNT} -eq 1 ]; then
      lpoptions -d wifiprinter${COUNT}
    fi
    COUNT=$COUNT+1
  done

echo "Finished"

exit 0