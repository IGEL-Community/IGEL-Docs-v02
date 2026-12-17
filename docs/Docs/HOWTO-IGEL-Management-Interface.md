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

  printf 'DEVICE ID\tDEVICE NAME\tUNIT ID\tIP ADDRESS\tOS VERSION\tMAC ADDRESS\tDEVICE FOLDER\tMOVED TO BIN\n'

  for offset in 0 100 200 300; do
    curl --get --silent --show-error --fail \
      --header "Authorization: Bearer ${IMI_TOKEN}" \
      --data-urlencode 'sort=name asc' \
      --data-urlencode 'limit=100' \
      --data-urlencode "offset=${offset}" \
      "${IMI_BASE_URL}/devices" |
    jq -r --argjson folders "$DEVICE_FOLDERS" '
      .items[] |
      [
        .id,
        .name,
        (.unitId // "-"),
        (.ip // "-"),
        (.version // "-"),
        (.macAddress // "-"),
        ($folders[.parentId | tostring] // ("Unknown (" + (.parentId | tostring) + ")")),
        (.movedToBin // "-")
      ] | @tsv
    '
  done | sort -f -t $'\t' -k7,7 -k2,2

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