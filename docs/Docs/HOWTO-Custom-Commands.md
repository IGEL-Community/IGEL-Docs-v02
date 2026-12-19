# HOWTO Custom Commands

-----

-----

<!--
Comments
-->

## Custom Commands in IGEL OS 12

Custom commands are executed at specific points of the system startup process.

- [IGEL KB: Custom Commands in IGEL OS 12](https://kb.igel.com/en/igel-os-base-system/current/custom-commands-in-igel-os-12)

    - **Base:** The commands defined here are executed at the specific execution times during the boot process. [IGEL KB: Base Custom Commands in IGEL OS 12](https://kb.igel.com/en/igel-os-base-system/current/base-custom-commands-in-igel-os-12)

    - **Network:** Commands for network-related execution times. [IGEL KB: Network Custom Commands in IGEL OS 12](https://kb.igel.com/en/igel-os-base-system/current/network-custom-commands-in-igel-os-12)

    - **Desktop:** Commands are executed at the specific execution times when the X server is launched. [IGEL KB: Desktop](https://kb.igel.com/en/igel-os-base-system/current/desktop-1)

    - **Reconfiguration:** Commands defined here is executed after settings relating to the local setup or the UMS have been changed. [IGEL KB: Reconfiguration Custom Commands in IGEL OS 12](https://kb.igel.com/en/igel-os-base-system/current/reconfiguration-custom-commands-in-igel-os-12)

Since multiple profiles with custom commands can overwrite each other, a method for combining custom commands is needed.

-----

-----

## Method for Managing Custom Commands

A profile can be setup with a wrapper script to look for custom command scripts. The wrapper script looks for related scripts.

- Use UMS Files to deploy the scripts to IGEL OS
- Create profile for Custom Commands that call the wrapper scripts

Final desktop command:

```bash linenums="1"
System --> System Customization --> Custom Commands --> Desktop --> Final desktop command --> /wfs/cc-desktop-3fdc.sh &
```

-----

-----

### Desktop

- [foo](../Docs/Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-cupsnetworkprinters.sh)
- [foo](./Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-cupsnetworkprinters.sh)


| Desktop Execution Times | Description | Basename of Scripts |
|-------------------------|-------------|---------------------|
| Desktop initialization | Executed during the boot process, before the X server is started | cc-desktop-1ini- |
| Before desktop start | The command is executed before the windowmanager and the autostart sessions are started. | cc-desktop-2bds- |
| Final desktop command | The command is executed after each user logon and desktop restart | cc-desktop-3fdc- |

| Name | Script |
|------|--------|
| Wrapper - Final desktop command | [LINK to script](../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc.sh) |
| Sort Desktop Icons | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-sorticons.sh" download>LINK to script</a> |
| Let user choose display DPI (first desktop start) | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-dpi.sh" download>LINK to script</a> |
| Add CUPS Network Printers | <a href="./Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-cupsnetworkprinters.sh" download>LINK to script</a> |
| USB Always On | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-usb-power.sh" download>LINK to script</a> |
| Set Permissions on Apache Webdav Folder | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-apache.sh" download>LINK to script</a> |
| Set Island.io as default browser | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-island.sh" download>LINK to script</a> |
| How to remove --> `Currently being shadowed - Disconnect` | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-remove-being-shadowed.sh" download>LINK to script</a> |
| AVD Post Session Logoff | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-avd-post-session-logoff.sh" download>LINK to script</a> |
| Close application after idle time (xprintidle) | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-idle-close-app.sh" download>LINK to script</a> |
| Reboot when lock screen running for WAIT_AFTER_START time | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-reboot-after-screen-lock.sh" download>LINK to script</a> |
| Set terminal window to black background | <a href="../Scripts/HOWTO-Custom-Commands-cc-desktop-3fdc-terminal.sh" download>LINK to script</a> |

-----

- Wrapper - Final desktop command

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: 
# Run all Final Desktop Commands
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

# run all final desktop scripts
ls /wfs/cc-desktop-3fdc-*.sh | while read LINE
  do
  echo "Starting: ${LINE}"
  $LINE &
  done

echo "Finished"

exit 0
```

-----

- Add CUPS Network Printers

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: 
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
```

-----

- USB Always on (Printer, Scanner, etc.)

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: 
# USB always on (Printer, Scanner, etc.)
# System > System Customization > Custom Commands > Desktop
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-usb-power"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

echo on | tee /sys/bus/usb/devices/*/power/level > /dev/null

echo "Finished"

exit 0
```

-----

- Set Permissions on Apache Webdav Folder

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: 
# Set Permissions on /var/www/webdav
#
# Custom Commands: Desktop: Final Desktop Command
#

# set up logging function
ACTION="apache2_set_permissions"
function log {
    logger -it "$ACTION" "$1"
}

log "Starting $ACTION"
chown -R www-data:www-data /services_rw/apache/var/www/webdav
chmod -R 775 /var/www/webdav/* /services_rw/apache/var/www/webdav
log "Ending $ACTION"
```

-----

- Sort Desktop Icons

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: 
# Sort Desktop Icons
#
# Custom Commands: Desktop: Final Desktop Command
#

# set up logging function
ACTION="sort_icons"
function log {
    logger -it "$ACTION" "$1"
}

# function to sort icons
function sort_icons {
    # iterate over each .desktop file in the directory
    for file in "$desktop_dir"/*.desktop; do
        # extract the file name without numeric prefix
        file_name="$(basename $file .desktop | sed 's/^[0-9]*_//')"
        # read the session name from the .desktop file
        session_name="$(grep -Po "(?<=^Name=).*" $file | sed -e 's/ /_/g')"
        # extract the app name from the file name
        app_name="$(echo $file_name | sed 's/_[0-9]*$//')"
        # extract the session ID from the filename
        session_id="$(basename $file .desktop | grep -Po "\d+$")"
        # construct the new filename based on the sorting format
        if [ "$sorting_format" -eq 1 ]; then
            new_filename="${session_name}_${app_name}_${session_id}.desktop"
        elif [ "$sorting_format" -eq 2 ]; then
            new_filename="${app_name}_${session_name}_${session_id}.desktop"
        else
            log "Invalid sorting format specified. Exiting."
            exit 1
        fi
        # check if the filename is already in the correct format
        if [[ ! "$file" =~ "${session_name}" ]]; then
        https://kb.igel.com/en/igel-apps/current/citrix-workspace-app    if [[ "$file" =~ "cwa" ]]; then
                log "Skipping ${file##*/} as cwa shortcuts should not be renamed"
            else
                # rename the .desktop file
                mv "$file" "$desktop_dir/$new_filename"
                log "Renamed ${file##*/} to $new_filename"
            fi
        else
            log "Skipping ${file##*/} as it is already in the correct format"
        fi
    done
}

log "Starting sort_icons script"

# define the directory containing the .desktop files
desktop_dir="/userhome/Desktop"

# specify the sorting format:
# set to 1 for "sessionname_appname_sessionid.desktop"
# set to 2 for "appname_sessionname_sessionid.desktop"
sorting_format=1

# execute the sorting function at the start of the script
sort_icons

# monitor for changes in the directory
while inotifywait -qq -e create -e modify -e delete "$desktop_dir"; do
    # execute the sorting function inside the loop
    sort_icons
done
```

-----

- Let user choose display DPI (first desktop start)

Shows a slider at the first desktop start so the user can pick the DPI for their monitor. The slider starts at the current DPI. The choice is saved with `setparam` and the desktop is refreshed. A marker file in `/wfs` stops the question from being asked again; delete it to ask again.

- To let users change the DPI at any time, use the profile template `Display scaling by changing DPI` in [HOWTO Profile Templates](./HOWTO-Profile-Templates.md). It adds a desktop / start menu icon (Custom Application) that runs the same command.
- To set a fixed DPI for all devices in a profile, use: `IGEL Setup -> User Interface -> Display Settings -> DPI Options -> Monitor DPI`
- If a UMS profile also sets the DPI, the profile value wins at the next settings update
- The command used by the script and the profile template:

```bash linenums="1"
setparam x.xserver0.auto_dpi off && setparam x.xserver0.dpi $(zenity --scale --min-value=30 --max-value=300 --step=5 --text="Please choose the DPI scale (96 default)" --value=$(getsysvalue x.xserver0.dpi)) && /usr/bin/wmrefresh
```

- Ask again at next desktop start:

```bash linenums="1"
rm /wfs/.cc-desktop-3fdc-dpi-done
```

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version:
# Ask the user to choose the display DPI (first desktop start only)
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-dpi"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

export DISPLAY=:0

# Remove this file to ask for the DPI again at the next desktop start
MARKER="/wfs/.cc-desktop-3fdc-dpi-done"
# Start the slider at the current DPI (96 if not set)
DEFAULT_DPI=$(getsysvalue x.xserver0.dpi 2>/dev/null)
DEFAULT_DPI=${DEFAULT_DPI:-96}

echo "Starting"

if [ -e "${MARKER}" ]; then
  echo "DPI already chosen (${MARKER} exists) - nothing to do"
  exit 0
fi

DPI=$(zenity --scale --title="Display DPI" --text="Please choose the DPI scale (96 default)" \
  --min-value=30 --max-value=300 --step=5 --value=${DEFAULT_DPI})

if [ -z "${DPI}" ]; then
  echo "No DPI selected (dialog cancelled)"
  exit 0
fi

echo "Setting DPI to ${DPI}"
setparam x.xserver0.auto_dpi off && setparam x.xserver0.dpi "${DPI}" && /usr/bin/wmrefresh
touch "${MARKER}"

echo "Finished"

exit 0
```

-----

- Set Island.io as the default browser

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version:
# Set Island.io as the default browser
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-island"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

if [ -e /services/island/usr/bin/island-browser-stable ]; then
  echo "APT FOUND: /services/island/usr/bin/island-browser-stable found"
  echo "Set Default Browser to Island"
  xdg-settings set default-web-browser island-browser.desktop
  echo "Clear Island Browser CacheStorage"
  rm -rf /userhome/.config/island/Default/Service\ Worker/CacheStorage/*
else
  echo "APT NOT FOUND: /services/island/usr/bin/island-browser-stable not found"
fi

echo "Finished"

exit 0
```

-----

- UMS Shadow to device -- How to remove --> `Currently being shadowed - Disconnect`

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version:
# UMS Shadow to device -- How to remove --> "Currently being shadowed - Disconnect"
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-remove-being-shadowed"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

sed -ie '/vncmessage/d' /config/vncserver/x11vnc0

echo "Finished"

exit 0
```

-----

- AVD Post Session Logoff

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Log off device after AVD ends
#

PROCESS_NAME="igelrdp3-avd"
# seconds between checks
CHECK_INTERVAL=5

ACTION="cc-desktop-3fdc-avd-post-session_logoff"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Started"

while true; do
  # Check if the process is running
  PID=$(pgrep -x "$PROCESS_NAME")
  if [ -n "$PID" ]; then
    echo "Found AVD Session" $PID
    while pgrep -x "$PROCESS_NAME" > /dev/null; do
      echo "$PROCESS_NAME is still running..."
      sleep $CHECK_INTERVAL
    done
    #logoff
    echo "AVD Session Ended - Now Logoff" $PID
    logoff
  fi
  sleep $CHECK_INTERVAL
done
```

-----

- Close application after idle time (xprintidle)

Closes an application when the desktop has been idle (no keyboard or mouse input) for `IDLE_LIMIT` seconds. Optionally removes the application's profile so the next user starts clean. Useful for shared / kiosk devices.

- Set `APP_NAME` (process name matched by `pgrep -f`) and `APP_CONFIG` (profile folder). Examples for Microsoft Edge and Chromium are in the script.
- Set `CLEAR_CONFIG="TRUE"` to remove the profile after the application is closed.
- `xprintidle` reports the time since the last keyboard / mouse input in milliseconds:

```bash linenums="1"
DISPLAY=:0 xprintidle
```

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version:
# Close an application (and optionally clear its profile) after the desktop has been idle for IDLE_LIMIT seconds
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-idle-close-app"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

# Application to close (matched with pgrep -f) and its profile / config folder
# Microsoft Edge:  APP_NAME="msedge"            APP_CONFIG="/userhome/.config/microsoft-edge"
# Chromium:        APP_NAME="chromium-browser"  APP_CONFIG="/userhome/.config/chromium"
APP_NAME="msedge"
APP_CONFIG="/userhome/.config/microsoft-edge"
# TRUE = remove the contents of APP_CONFIG after closing the application
CLEAR_CONFIG="FALSE"
IDLE_LIMIT=300      # idle time limit in seconds (5 minutes)
CHECK_INTERVAL=5    # seconds between checks

CLOSED=false

echo "Starting: close ${APP_NAME} after ${IDLE_LIMIT} seconds idle"

while true; do
  # xprintidle returns the X idle time in milliseconds
  IDLE_MS=$(DISPLAY=:0 /usr/bin/xprintidle 2>/dev/null) || IDLE_MS=0
  IDLE_TIME=$(( ${IDLE_MS:-0} / 1000 ))
  if [ "$IDLE_TIME" -ge "$IDLE_LIMIT" ]; then
    if [ "$CLOSED" = false ] && pgrep -f "${APP_NAME}" > /dev/null; then
      echo "Idle for ${IDLE_TIME} seconds - closing ${APP_NAME}"
      pkill -9 -f "${APP_NAME}"
      if [ "${CLEAR_CONFIG}" = "TRUE" ]; then
        echo "Clearing ${APP_CONFIG}"
        rm -rf "${APP_CONFIG:?}"/*
      fi
      CLOSED=true
    fi
  else
    CLOSED=false
  fi
  sleep "$CHECK_INTERVAL"
done
```

-----

- Reboot after lock screen running for `WAIT_AFTER_START`

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version:
# Reboot when lock screen running for WAIT_AFTER_START
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-reboot-after-lock-screen"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

PROCESS_NAME="lightdm-igel-greeter"
CHECK_INTERVAL=5    # seconds between checks
WAIT_AFTER_START=300  # 5 minutes in seconds
#WAIT_AFTER_START=10  # 5 minutes in seconds

echo "Starting"

while true; do
    # Check if the process is running
    PID=$(pgrep -f "$PROCESS_NAME")
    echo $PID

    if [ -n "$PID" ]; then
        echo "[$(date)] $PROCESS_NAME started with PID $PID. Waiting $WAIT_AFTER_START seconds..."
        sleep "$WAIT_AFTER_START"

        # Recheck if process is still running
        PID=$(pgrep -f "$PROCESS_NAME")
        if [ -n "$PID" ]; then
            echo "[$(date)] $PROCESS_NAME still running. Reboot ..."
            pkill -f ${PROCESS_NAME}
            reboot
        fi
    fi

    sleep "$CHECK_INTERVAL"
done
```

-----

- Set terminal window to black background

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: Tue Mar 17 10:17:19 AM MDT 2026
#
# Custom Commands: Desktop: Final Desktop Command
#

ACTION="cc-desktop-3fdc-terminal"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

if [ -e /wfs/terminalrc ]; then
  echo "Terminal settings found and removed"
  rm -f /wfs/terminalrc
fi

cat << "EOF" > /wfs/terminalrc
ColorForeground=#FFFFFF
ColorBackground=#000000
ColorCursor=#FFFFFF
ColorPalette=#000000;#AA0000;#00AA00;#AA5500;#0000AA;#AA00AA;#00AAAA;#AAAAAA;#555555;#FF5555;#55FF55;#FFFF55;#5555FF;#FF55FF;#55FFFF;#FFFFFF
EOF

chmod a+r /wfs/terminalrc
mkdir -p /userhome/.config/xfce4/terminal
chown -R user:users /userhome/.config/xfce4
ln -svf /wfs/terminalrc /userhome/.config/xfce4/terminal/terminalrc


echo "Finished"

exit 0
```

-----

-----

### Base


| Base Execution Times | Description | Basename of Scripts |
|----------------------|-------------|---------------------|
| Final initialization command | command is executed during boot, after the initialization | cc-base-4fic- |

| Name | Script |
|------|--------|
| Wrapper - Final initialization command | <a href="../Scripts/HOWTO-Custom-Commands-cc-base-4fic.sh" download>LINK to script</a> |
| Link /media/hostname to /media mount point (GParted) | <a href="../Scripts/HOWTO-Custom-Commands-cc-base-4fic-linkmediadisk.sh" download>LINK to script</a> |
| Link Shokz fix for 12.8+ | <a href="../Scripts/HOWTO-Custom-Commands-cc-base-4fic-shokz.sh" download>LINK to script</a> |

-----

- Wrapper - Final Base initialization command

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

#
# Version: 
# Run all Final Base Initialization Commands
#
# Custom Commands: Base: Final Initialization Command
#

ACTION="cc-base-4fic"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

# run all final desktop scripts
ls /wfs/cc-base-4fic-*.sh | while read LINE
  do
  echo "Starting: ${LINE}"
  $LINE &
  done

echo "Finished"

exit 0
```

-----

- Link /media/hostname to /media mount point (GParted)

```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

# 
# Custom Commands: Base: Final Initialization Command
#
# After using GParted to format rest of desk
#
# Link /media/hostname to /media mount point
# 

ACTION="cc-base-4fic-linkmediadisk"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

MOUNTPOINT=$(mount | grep "/media" | cut -d " " -f 3)
NEWLINK="/media/$(hostname)"

# exit if no media mount point
if [ "${MOUNTPOINT}" == "" ]; then
  echo "No media mount point to link to."
  exit 0
fi

if [ -L ${NEWLINK} ]; then
  echo "Unlinking ${NEWLINK}"
  unlink ${NEWLINK}
elif [  -d ${NEWLINK} ]; then
  echo "${NEWLINK} is a directory. Not linking ${NEWLINK} to ${MOUNTPOINT}"
  exit 1
fi

ln -svf ${MOUNTPOINT} ${NEWLINK}
```

-----

- Shokz shutdown fix found in 12.8.0-12.8.4 12.9.0


```bash linenums="1"
#!/bin/bash
#set -x
#trap read debug

# 
# Custom Commands: Base: Final Initialization Command
#
# Shokz shutdown fix found in 12.8.0-12.8.4 12.9.0
#

ACTION="cc-base-4fic-shokz"

# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

echo "Starting"

# Get IGEL OS version from /etc/os-release
IGEL_VERSION=$(sed -n 's/^VERSION="\([^"]*\)"/\1/p' /etc/os-release)

MIN_VERSION="12.8.0"

echo "IGEL OS version: $IGEL_VERSION"

if [ "$(printf '%s\n' "$MIN_VERSION" "$IGEL_VERSION" | sort -V | head -n1)" = "$MIN_VERSION" ]; then
    echo "IGEL OS version is greater than or equal to 12.8.x"
    printf '%s\n' 'ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="3511", ENV{ID_MODEL_ID}=="2b0a|2b1e|2f06", ENV{ID_INPUT_KEY}="0"' > /etc/udev/rules.d/69-shokz-no-power-switch.rules
    udevadm control --reload-rules
else
    echo "IGEL OS version is less than 12.8.x"
    echo "Shokz fix not required for IGEL OS < 12.8.x"
    printf '%s\n' 'ACTION!="remove", SUBSYSTEM=="input", KERNEL=="event*", ENV{ID_VENDOR_ID}=="3511", ENV{ID_MODEL_ID}=="2b0a|2b1e|2f06", ENV{ID_INPUT_KEY}="0"'
fi

echo "Finished"
```