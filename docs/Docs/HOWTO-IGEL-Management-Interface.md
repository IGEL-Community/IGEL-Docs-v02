# HOWTO IGEL Management Interface (IMI)

IGEL Management Interface (IMI) enables you to connect UMS to systems management tools. It is a programming interface that can create and delete thin clients, move them between directories, reboot them and much more. Its implementation as a REST API makes IMI agnostic of hardware platforms, operating systems and programming languages, thus ensuring maximum interoperability.

**NOTE:** The existing IGEL Management Interface (IMI) API V3 and the new IGEL Management Interface 2.0 are separate APIs. Both APIs are currently supported.

-----

## IGEL Management Interface 2.0 (IMI 2.0) (UMS 12.16.100+)

- [IGEL KB: IGEL Management Interface 2.0 (IMI 2.0)](https://kb.igel.com/en/igel-management-interface/current/igel-management-interface-2-0-imi-2-0)

- [IGEL KB: Create a Personal Access Token for IMI 2.0](https://kb.igel.com/en/igel-management-interface/current/create-a-personal-access-token-for-imi-2-0)

### Sample Scripts with IMI 2.0

- List the applications in the UMS, sorted by category and name, with their default version and number of versions

```bash linenums="1"
cat << "EOF" > igel-imi2-list-apps.sh
#!/bin/bash
#set -x
#trap read debug

UMS_SERVER="UMS-SERVER-HERE"
IMI_BASE_URL="https://${UMS_SERVER}:8443/imi-service/api/v1"
IMI_TOKEN="PAT-STRING-HERE"

#
# List the applications in the UMS, sorted by category and name,
# with their default version and number of versions.
#

{
  printf 'APP ID\tAPPLICATION\tDEFAULT VERSION\tCATEGORY\tVERSIONS\n'

  for offset in 0 100 200 300; do
    curl --get --silent --show-error --fail \
      --header "Authorization: Bearer ${IMI_TOKEN}" \
      --data-urlencode 'sort=name asc' \
      --data-urlencode 'limit=100' \
      --data-urlencode "offset=${offset}" \
      "${IMI_BASE_URL}/apps" |
    jq -r '
      .items[] |
      .currentDefaultVersionId as $id |
      [
        .appLineId,
        .name,
        ([.versions[] | select(.versionId == $id) | .version][0] // "-"),
        (.category // "-"),
        (.versions | length)
      ] | @tsv
    '
  done | sort -f -t $'\t' -k4,4 -k2,2

} | awk -F '\t' '
BEGIN {
    printf "\n\n"
}
{
    for (i = 1; i <= NF; i++) {
        if (length($i) > width[i])
            width[i] = length($i)
        data[NR,i] = $i
    }
    if (NF > maxfields)
        maxfields = NF
}
END {
    for (row = 1; row <= NR; row++) {
        for (i = 1; i <= maxfields; i++)
            printf "%-*s  ", width[i], data[row,i]
        printf "\n"

        if (row == 1) {
            for (i = 1; i <= maxfields; i++) {
                for (j = 1; j <= width[i]; j++)
                    printf "-"
                printf "  "
            }
            printf "\n"
        }
    }
    printf "\nTotal Applications: %d\n\n", NR-1
}'
EOF
chmod a+rx igel-imi2-list-apps.sh
```

- List all versions of the base system application in the UMS

```bash linenums="1"
cat << "EOF" > igel-imi2-list-base_system.sh
#!/bin/bash
#set -x
#trap read debug

UMS_SERVER="UMS-SERVER-HERE"
IMI_BASE_URL="https://${UMS_SERVER}:8443/imi-service/api/v1"
IMI_TOKEN="PAT-STRING-HERE"

#
# List all versions of the base system application in the IMI system
#

{
  printf 'APP ID\tAPPLICATION\tVERSION ID\tVERSION\tDEFAULT\n'

  for offset in 0 100 200 300; do
    curl --get --silent --show-error --fail \
      --header "Authorization: Bearer ${IMI_TOKEN}" \
      --data-urlencode 'sort=name asc' \
      --data-urlencode 'limit=100' \
      --data-urlencode "offset=${offset}" \
      "${IMI_BASE_URL}/apps" |
    jq -r '
      .items[] |
      select(.name == "base_system") as $app |
      $app.versions[] |
      [
        $app.appLineId,
        $app.name,
        .versionId,
        .version,
        (if .versionId == $app.currentDefaultVersionId
         then "Yes" else "No" end)
      ] | @tsv
    '
  done | sort -t $'\t' -k4,4Vr

} | awk -F '\t' '
BEGIN {
    printf "\n\n"
    fmt = "%-10s %-20s %-12s %-25s %-10s\n"
}
NR == 1 {
    printf fmt, $1, $2, $3, $4, $5
    printf fmt, "----------", "--------------------",
                "------------", "-------------------------",
                "----------"
    next
}
{
    printf fmt, $1, $2, $3, $4, $5
}
END {
    printf "\nTotal Versions: %d\n\n", NR-1
}'
EOF
chmod a+rx igel-imi2-list-base_system.sh
```

- Retrieve device directories and create ID-to-name lookup sorted by device folder and device name

```bash linenums="1"
cat << "EOF" > igel-imi2-list-devices.sh
#!/bin/bash
#set -x
#trap read debug

UMS_SERVER="UMS-SERVER-HERE"
IMI_BASE_URL="https://${UMS_SERVER}:8443/imi-service/api/v1"
IMI_TOKEN="PAT-STRING-HERE"

#
# Retrieve device directories and create ID-to-name lookup sorted by
# device folder and device name.
#

# Match direct fields, nested properties and named property records.
COMMENT_JQ='
  def iscomment: type == "string" and
    (ascii_downcase | gsub("[ _-]"; "") | test("^(device)?comments?$"));
  def populated: type == "string" and test("[^[:space:]]");
  def candidates:
    .. | objects |
    (to_entries[] | select(.key | iscomment) | .value),
    (select((.name // .key // .label // .attributeName // .propertyName) | iscomment)
      | (.value // .attributeValue // .propertyValue));
  def device_comment:
    first((.details.comment?, .comment?, (candidates |
      if type == "object" then (.value // .text) else . end))
      | select(populated)) // "-";
'

if [[ ${1:-} == --debug-comment ]]; then
  [[ ${2:-} =~ ^[0-9]+$ ]] || { echo "Usage: $0 --debug-comment DEVICE_ID" >&2; exit 2; }
  set -o pipefail
  curl --silent --show-error --fail \
    --header "Authorization: Bearer ${IMI_TOKEN}" \
    "${IMI_BASE_URL}/devices/$2?include=details" |
  jq -e "$COMMENT_JQ"'
    {matched: (device_comment != "-"),
     fields: [paths as $p | getpath($p) as $v |
       select(($p | length) == 1 or
         ($p | map(tostring) | join(".") | test("detail|comment|custom|propert|attrib";"i")) or
         ($v | iscomment)) |
       {path:$p, type:($v|type)} +
       (if ($v|type) == "string" then
         {populated:($v|populated), comment_label:($v|iscomment)} else {} end)]}
  '
  exit $?
fi

DEVICE_FOLDERS=$(
  curl --get --silent --show-error --fail \
    --header "Authorization: Bearer ${IMI_TOKEN}" \
    --data-urlencode 'limit=10000' \
    --data-urlencode 'offset=0' \
    "${IMI_BASE_URL}/device-directories" |
  jq -ce '
    .items |
    map({key: (.id | tostring), value: .name}) |
    from_entries
  '
) && {

  printf 'DEVICE ID\tDEVICE NAME\tUNIT ID\tIP ADDRESS\tOS VERSION\tMAC ADDRESS\tDEVICE FOLDER\tCOMMENT\n'

  for offset in 0 100 200 300; do
    curl --get --silent --show-error --fail \
      --header "Authorization: Bearer ${IMI_TOKEN}" \
      --data-urlencode 'include=details' \
      --data-urlencode 'sort=name asc' \
      --data-urlencode 'limit=100' \
      --data-urlencode "offset=${offset}" \
      "${IMI_BASE_URL}/devices" |
    jq -r --argjson folders "$DEVICE_FOLDERS" "$COMMENT_JQ"'
      .items[] |
      [
        .id,
        .name,
        (.unitId // "-"),
        (.ip // "-"),
        (.version // "-"),
        (.macAddress // "-"),
        ($folders[.parentId | tostring] // ("Unknown (" + (.parentId | tostring) + ")")),
        device_comment
      ] | @tsv
    '
  done | {
    while IFS= read -r row; do
      id=${row%%$'\t'*}
      if [[ $row == *$'\t-' && $id =~ ^[0-9]+$ ]]; then
        if comment=$(curl --silent --show-error --fail \
            --header "Authorization: Bearer ${IMI_TOKEN}" \
            "${IMI_BASE_URL}/devices/$id?include=details" |
            jq -er "$COMMENT_JQ"'[device_comment] | @tsv'); then
          row="${row%-}$comment"
        else
          echo "Could not read details for device $id" >&2
        fi
      fi
        printf '%s\n' "$row"
      done
  } | sort -f -t $'\t' -k7,7 -k2,2

} | awk -F '\t' '
BEGIN {
    printf "\n\n"
}
{
    for (i = 1; i <= NF; i++) {
        if (length($i) > width[i])
            width[i] = length($i)
        data[NR,i] = $i
    }
    if (NF > maxfields)
        maxfields = NF
}
END {
    for (row = 1; row <= NR; row++) {
        for (i = 1; i <= maxfields; i++)
            printf "%-*s  ", width[i], data[row,i]
        printf "\n"

        if (row == 1) {
            for (i = 1; i <= maxfields; i++) {
                for (j = 1; j <= width[i]; j++)
                    printf "-"
                printf "  "
            }
            printf "\n"
        }
    }
    printf "\nTotal Devices: %d\n\n", NR-1
}'
EOF
chmod a+rx igel-imi2-list-devices.sh
```

- Reboot a device

```bash linenums="1"
cat << "EOF" > igel-imi2-reboot-device.sh
#!/usr/bin/env bash
# Requires Bash, curl, jq and IMI scopes imi:devices:read and imi:devices:command.

#
# Prompt for the device name and IMI token if not supplied in environment
# variables. Then submit a reboot command to UMS and monitor the device
# until it is offline and then online again.
#

UMS_SERVER="UMS-SERVER-HERE"

set -euo pipefail
die() { echo "$*" >&2; exit 1; }
mode=confirm
case ${1:-} in
  --dry-run|--yes|--monitor) mode=$1; shift ;;
  -h|--help) echo "Usage: $0 [--dry-run|--yes|--monitor] [DEVICE_NAME]"; exit ;;
esac
(( $# <= 1 )) || die "Supply exactly one device name."
name=${1:-}
if [[ -z $name ]]; then IFS= read -rp "Device name: " name; fi
[[ -n $name && $name != -* ]] || die "Invalid device name or option."
base=${IMI_BASE_URL:-https://${UMS_SERVER}:8443/imi-service/api/v1}
base=${base%/}
[[ $base == https://* ]] || die "HTTPS required."
if [[ -z ${IMI_TOKEN:-} ]]; then
  IFS= read -rsp "IMI token: " IMI_TOKEN
  echo >&2
fi
[[ -n $IMI_TOKEN && $IMI_TOKEN != *$'\n'* && $IMI_TOKEN != *$'\r'* ]] || die "Invalid token."
export -n IMI_TOKEN
request() {
  printf 'Authorization: Bearer %s\n' "$IMI_TOKEN" |
    curl -q -fsS --connect-timeout 10 --max-time 120 -H @- "$@"
}
offset=0
id=''
while :; do
  page=$(request -G --data-urlencode 'sort=name asc' --data-urlencode limit=100 \
    --data-urlencode "offset=$offset" "$base/devices")
  jq -e --argjson off "$offset" '(.items|type)=="array" and (.total|type)=="number" and .offset==$off' <<<"$page" >/dev/null || die "Invalid inventory response."
  matches=$(jq -c --arg n "$name" '[.items[]|select(.name==$n)]' <<<"$page")
  if [[ $matches != '[]' ]]; then
    [[ -z $id && $(jq length <<<"$matches") == 1 ]] || die "Duplicate device name. No command sent."
    device=$(jq -c '.[0]' <<<"$matches")
    id=$(jq -r '.id' <<<"$device")
    [[ $id =~ ^[0-9]+$ ]] || die "Invalid device ID."
    jq -e '.movedToBin==null or .movedToBin==false' <<<"$device" >/dev/null || die "Device is in the Recycling Bin."
  fi
  count=$(jq '.items|length' <<<"$page")
  total=$(jq '.total' <<<"$page")
  offset=$((offset+count))
  ((offset < total)) || break
  ((count > 0)) || die "Incomplete inventory."
done
[[ -n $id ]] || die "No exact match for $name."
jq -r '"Device: \(.name)  ID: \(.id)  IP: \(.ip // "-")  Unit: \(.unitId // "-")"' <<<"$device"
if [[ $mode == --dry-run ]]; then echo "Dry run. No command sent."; exit 0; fi
if [[ $mode == confirm ]]; then
  read -rp "Reboot $name and interrupt active sessions? [y/N] " answer
  [[ $answer == [yY] || $answer == yes ]] || { echo "Cancelled."; exit 0; }
fi
interval=${POLL_INTERVAL:-2}
timeout=${REBOOT_TIMEOUT:-600}
[[ $interval =~ ^[1-9][0-9]{0,6}$ && $timeout =~ ^(0|[1-9][0-9]{0,6})$ ]] ||
  die "Use whole seconds for POLL_INTERVAL (>0) and REBOOT_TIMEOUT (0 disables timeout)."

# Boot-time fields vary across UMS releases. Ignore absent or empty values.
boot_time() {
  jq -r '(.details.lastBootTime // .details.lastBoottime // .lastBootTime // .lastBoottime // empty)
    | select(type=="string" or type=="number") | tostring | select(.!="0" and .!="-" and .!="unknown")'
}
url="$base/devices/$id?include=details,connectionstate"
before=$(request "$url") || die "Cannot read device details. No reboot sent."
initial=$(boot_time <<<"$before")
echo "Initial boot time: ${initial:-unavailable}"
ip=$(jq -r '.ip // empty' <<<"$device")
probe=0
misses=0
hits=0
if [[ ${USE_PING:-0} == 1 ]]; then
  [[ $ip =~ ^[0-9]+(\.[0-9]+){3}$ ]] || die "No IPv4 address to ping."
  command -v ping >/dev/null || die "ping is required for USE_PING=1."
  ping -n -c 1 -W 1 "$ip" >/dev/null || die "No initial ping reply from $ip. No reboot sent."
  probe=1
fi
if [[ $mode == --monitor ]]; then
  echo "Monitoring only. No reboot sent."
  status=unknown
else
  result=$(request -H 'Content-Type: application/json' --data '{"commandType":"reboot"}' \
    "$base/devices/$id/command?waitForResult=false") || die "Reboot unconfirmed. Check UMS before retrying."
  cmdid=$(jq -er '.commandId | select(. != null) | tostring | @uri' <<<"$result") ||
    die "Missing command ID. Check UMS before retrying."
  echo "Reboot submitted ($cmdid)."
  status=pending
fi
echo "Waiting for a boot-time change or reconnect. Ctrl+C stops monitoring."
start=$SECONDS
offline=0
while :; do
  remaining=15
  if ((timeout)); then
    left=$((timeout - SECONDS + start))
    (( left > 0 )) || die "Timed out after ${timeout}s. No confirmed recovery. Check UMS before retrying."
    if (( left < remaining )); then remaining=$left; fi
  fi
  state=unknown
  boot=""
  network=disabled
  if ((probe)); then
    if ping -n -c 1 -W 1 "$ip" >/dev/null; then
      network=up
      if ((misses>=2)); then hits=$((hits+1)); else misses=0; fi
    elif [[ $? == 1 ]]; then
      network=down
      misses=$((misses+1))
      hits=0
    else
      network=error
      misses=0
      hits=0
    fi
  fi
  if reply=$(request --max-time "$remaining" "$url"); then
    boot=$(boot_time <<<"$reply") || boot=""
    state=$(jq -er '.connectionState.state | ascii_downcase' <<<"$reply") || state=unknown
  fi
  printf '[%ss] %s  UMS=%s  boot=%s  ping=%s\n' "$((SECONDS-start))" "$name" "$state" "${boot:-unavailable}" "$network"
  if [[ $state == offline ]]; then offline=1; fi
  if [[ $state == online ]]; then
    if [[ -n $initial && -n $boot && $initial != "$boot" ]]; then
      echo "$name is online with a changed boot time."; exit 0
    elif ((offline)); then
      echo "$name reconnected to UMS."; exit 0
    elif ((hits>=2)); then
      echo "$ip is reachable again and UMS reports online. Network recovery only; reboot unverified."; exit 0
    fi
  fi
  # Only explicit device states count. A failed HTTP request is not a disconnect.
  if [[ $status != success && $status != timeout && $status != unknown ]]; then
    if (( timeout && SECONDS-start+remaining > timeout )); then remaining=$((timeout-SECONDS+start)); fi
    if ((remaining>0)) && reply=$(request --max-time "$remaining" "$base/devices/commands/$cmdid"); then
      status=$(jq -er '.status | ascii_downcase' <<<"$reply") || status=pending
      echo "Command status: $status"
      [[ $status != failed ]] || die "UMS reported reboot failure: $reply"
    fi
  fi
  delay=$interval
  if ((timeout && SECONDS-start+delay > timeout)); then delay=$((timeout-SECONDS+start)); fi
  if ((delay>0)); then sleep "$delay"; fi
done
EOF
chmod a+rx igel-imi2-reboot-device.sh
```

-----

-----

## IMI Documentation (Pre UMS 12.16.100)

- [KB: IGEL Management Interface (IMI)](https://kb.igel.com/en/igel-management-interface/current/imi-manual)

-----

### Powershell IGEL API


PSIGEL is a powershell module that makes use of the REST API provided by the IGEL Management Interface (IMI).

- [PSIGEL](https://codeberg.org/falkheiland/PSIGEL)

-----

-----

### Sample Scripts

Script using the `curl` command

```bash linenums="1"
#!/bin/bash
set -x
trap read debug

#
# Sample IGEL IMI Commands
#

#
# Variables -- Edit for your UMS configuration
#

IGEL_Account="account:password"
IGEL_URL="https://igel-server-name:8443"

#
# Get IGEL Cookie header
#

COOKIEHDR=`curl --insecure --request POST --user "$IGEL_Account" $IGEL_URL/umsapi/v3/login | cut -c 13-99 | sed s/\"}$//`


# Get Asset Information

curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/assetinfo

# Get Asset Information for device id 64721 (replace with a valid ID)

#curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/thinclients/64721
#curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/thinclients/64721?facets=details

# Get Profile

curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v2/profiles

# Get Master Profile

curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/masterprofiles

# Get Thin Client Directory

curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/directories/tcdirectories

# Get Profile Directory

curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/directories/profiledirectories

# Get Firmware

curl --insecure --request GET --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/firmwares

# Get Server Status

curl --insecure --request GET --header "Cookie: COOKIEHDR" $IGEL_URL/umsapi/v3/serverstatus

# Logout

curl --insecure --request POST --header "Cookie: $COOKIEHDR" $IGEL_URL/umsapi/v3/logout
```