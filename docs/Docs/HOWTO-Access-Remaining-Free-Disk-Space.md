# HOWTO Access Remaining Free Disk Space on IGEL OS 12 Device

<!--
Comments
-->

-----

## IGEL OS 12 and 64GB File System

IGEL OS 12 currently, as of 7 June 2025, only uses 64GB of the disk drive.

The following steps can be used to get access to the remaining disk drive.

-----

## Use GParted Live iso to add partition

### Steps to be done on PC:

- Download ISO image [GParted Live iso](https://gparted.org/download.php)
- Image USB device [Windows OS](https://kb.igel.com/en/igel-os/current/create-usb-installation-medium-windows) or [IGEL Community: HOWTO Create USB installation medium](HOWTO-Create-USB-Installation-medium.md)

### Steps to be done on IGEL OS:

- Configure the IGEL Setup (or UMS Profile), to enable Storage Hotplug at **Devices->Storage Devices->Storage Hotplug** and **User browse directory**
- Plug in USB device created on PC

<!--
- Make USB device bootable (open a terminal window as root)

```bash linenums="1"
cd /media/USB_Device_Name/utils/linux
bash makeboot.sh /dev/device_mount_point (lsblk can be used to determine device_mount_point)
```
-->

- Reboot PC from USB created GParted
- Select the top item and then select the defaults for the remaining items
- Create and add/save a new partition from free space remaining on PC
- Format the new partition as ext4
- Reboot into IGEL OS and remove USB device

-----

## Script to link /media/hostname to /media mount point

```bash linenums="1"
cat << "EOF" > cc-base-4fic-linkmediadisk.sh
#!/bin/bash
#set -x
#trap read debug

# 
# Custom Commands: Desktop: Final Desktop Command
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
EOF
chmod a+rx cc-base-4fic-linkmediadisk.sh
```

-----

## How to create and use an Encrypted Disk

Summary of steps:

- GParted to create the ext4 journaling filesystem partition
- cryptsetup to encrypt it and format it with an ext4 journaling filesystem
- Create script to mount disk
- Create script to unmount disk
- Back up the encryption header

### Encrypt the partition with LUKS2

- Determine the the device

```bash linenums="1"
lsblk -o NAME,SIZE,MODEL,FSTYPE,MOUNTPOINTS | head
```

```bash linenums="1"
NAME          SIZE MODEL
sdc           1.8T BUP Slim SL
```

- Encrypt disk

```bash linenums="1"
cryptsetup luksFormat \
  --type luks2 \
  --cipher aes-xts-plain64 \
  --key-size 512 \
  --hash sha256 \
  --pbkdf argon2id \
  /dev/sdc
```

- Type `YES` and then enter and verify your encryption passphrase
- These settings provide AES-256-XTS encryption using two 256-bit keys

### Unlock the Encrypted Partition

```bash linenums="1"
cryptsetup luksOpen /dev/sdc encrypted_disk
```

- This creates the decrypted block device

```bash linenums="1"
/dev/mapper/encrypted_disk
```

### Create the ext4 Journaling Filesystem

```bash linenums="1"
mkfs.ext4 -L EncryptedData /dev/mapper/encrypted_disk
```

- The disk will now have the following structure

```mermaid
flowchart TB
    subgraph DISK["Physical disk — /dev/sdc"]
        subgraph LUKS["LUKS2 encrypted container"]
            subgraph HEADER["LUKS2 header — 16 MiB"]
                KEY["Keyslot 0<br/>Argon2id<br/>Memory: 1 GiB<br/>Time cost: 4<br/>Threads: 4<br/>SHA-256"]
            end
            subgraph DATA["Encrypted data — AES-256-XTS"]
                EXT4["ext4 journaling filesystem<br/>512-bit combined encryption key<br/>/dev/mapper/encrypted_disk"]
            end
        end
    end

    style DISK fill:#f1f3f5,stroke:#64748b,stroke-width:2px,color:#111
    style LUKS fill:#e2d5c9,stroke:#d97706,stroke-width:2px,color:#111
    style HEADER fill:#fef3c7,stroke:#ca8a04,stroke-width:2px,color:#111
    style KEY fill:#fef9e7,stroke:#ca8a04,color:#111
    style DATA fill:#dce8d5,stroke:#16a34a,stroke-width:2px,color:#111
    style EXT4 fill:#c3cdb9,stroke:#16a34a,stroke-width:2px,color:#111
```

### Mount the Encrypted Disk

```bash linenums="1"
mkdir -p /media/secure
mount /dev/mapper/encrypted_disk /media/secure
```

- Give user ownership

```bash linenums="1"
chown user:users /media/secure
```

- Verify

```bash linenums="1"
df -hT /media/secure
lsblk -f
```

### Verify Encryption and Encryption Status

```bash linenums="1"
cryptsetup luksDump /dev/sdc
cryptsetup status encrypted_disk
```

| Parameter           | Value           |
|---------------------|-----------------|
| Encryption type     | LUKS2           |
| Cipher              | AES-XTS-Plain64 |
| Combined key size   | 512 bits        |
| Password derivation | Argon2id        |
| Filesystem          | ext4            |
| Journaling          | Enabled         |
| Partition table     | GPT             |

### Unmount and Lock the Disk

```bash linenums="1"
umount /media/secure
cryptsetup luksClose encrypted_disk
```

### To Access the Disk Again

```bash linenums="1"
cryptsetup luksOpen /dev/sdc encrypted_disk
mount /dev/mapper/encrypted_disk /media/secure
```

### Secure Disk Open and Close Scripts

#### Secure Disk Open

```bash linenums="1"
cat << "EOF" > secure-disk-open.sh
#!/bin/bash
#set -x
#trap read debug

# Encrypt the partition with LUKS2

# cryptsetup luksFormat \
#   --type luks2 \
#   --cipher aes-xts-plain64 \
#   --key-size 512 \
#   --hash sha256 \
#   --pbkdf argon2id \
#   /dev/sdc

# Unlock the encrypted partition

# cryptsetup luksOpen /dev/sdc encrypted_disk

# Create the ext4 journaling filesystem

# mkfs.ext4 -L EncryptedData /dev/mapper/encrypted_disk

# Verify encryption

# cryptsetup luksDump /dev/sdc

# check the active encryption status

# cryptsetup status encrypted_disk

ACTION="secure-disk-open"
# Send all stdout/stderr from this script to journald/syslog
#exec > >(logger -t "$ACTION") 2>&1

# find disk
#lsblk | head

# Print only the selected device path to stdout.
rows=$(lsblk -dnro NAME,TYPE,SIZE) || exit 2
devices=()
while read -r name type size; do
    [[ $type == disk && $name != igf* ]] || continue
    devices+=("/dev/$name")
    printf '%2d) %-20s %s\n' "${#devices[@]}" "/dev/$name" "$size" >&2
done <<< "$rows"

if (( ! ${#devices[@]} )); then
    echo "No matching disks found." >&2
    exit 2
fi

while true; do
    printf 'Select a device number or q to quit: ' >&2
    read -r answer || exit 1
    [[ $answer == [qQ] ]] && exit 1
    for i in "${!devices[@]}"; do
        if [[ $answer == "$((i + 1))" ]]; then
            printf '%s\n' "${devices[i]}"
            DEVICE="${devices[i]}"
            break 2
        fi
    done
    echo "Invalid selection. Try again." >&2
done

cryptsetup -v luksOpen "$DEVICE" encrypted_disk
mkdir -pv /media/secure
mount -v /dev/mapper/encrypted_disk /media/secure
EOF
chmod a+rx secure-disk-open.sh
```

#### Secure Disk Close

```bash linenums="1"
cat << "EOF" > secure-disk-close.sh
#!/bin/bash
#set -x
#trap read debug

ACTION="secure-disk-close"
# Send all stdout/stderr from this script to journald/syslog
exec > >(logger -t "$ACTION") 2>&1

umount -v /media/secure
cryptsetup -v luksClose encrypted_disk
cryptsetup -v status encrypted_disk
EOF
chmod a+rx secure-disk-open.sh
```

-----

-----

### Back up the Encryption Header

This is extremely important. If the LUKS header and necessary key material are destroyed, even knowing the correct password may not allow you to recover your data. 

**NOTE:** `Store the header backup securely on a separate device`

#### Back up LUKS2 header

```bash linenums="1"
cryptsetup luksHeaderBackup /dev/sdc \
  --header-backup-file sdc-luks2-header.img
```

#### Inspect header backup

```bash linenums="1"
cryptsetup luksDump sdc-luks2-header.img
```

#### Restore LUKS2 header

```bash linenums="1"
cryptsetup luksHeaderRestore /dev/sdc \
  --header-backup-file sdc-luks2-header.img
```

#### Test passphrase

```bash linenums="1"
cryptsetup open --test-passphrase /dev/sdc
```

#### Verify restored header

```bash linenums="1"
cryptsetup luksDump /dev/sdc
```
