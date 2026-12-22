# IGEL News: Builds OS 12

**NOTE:**

----

## 2026-12-22 - [12.8.4 PR4](https://app.igel.com/app/base_system/12.8.4+4)

```
The new BUILD 12.8.4 PR2 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1797597801    |
| Xorg X11 Server                           | 21.1.26-1igel1794815065          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.6-1~deb12u1+i1igel1797509356  |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.16-dfsg-1igel1789371158      |
| Virtualbox X11 Guest Utils                | 7.2.16-dfsg-1igel1789371158      |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.4 LTS PR 3

## Security Fixes

- Fixed webkit2gtk security issues CVE-2026-79275, CVE-2026-79149, CVE-2026-79130, CVE-2026-79043, CVE-2026-20676, CVE-2026-20652, CVE-2026-20644, CVE-2026-20636, CVE-2026-20635, CVE-2026-20608, CVE-2026-113897, CVE-2026-11065, CVE-2026-11061, CVE-2026-10974, CVE-2025-43511, CVE-2025-43457 and CVE-2025-43214.
- Fixed libwebsockets security issue CVE-2026-19773.
- Fixed wpewebkit security issues CVE-2026-43745, CVE-2026-43742, CVE-2026-43740, CVE-2026-43734, CVE-2026-43732, CVE-2026-43731, CVE-2026-43727, CVE-2026-43726, CVE-2026-43725, CVE-2026-43721, CVE-2026-43720, CVE-2026-43716, CVE-2026-43715, CVE-2026-43713, CVE-2026-43712, CVE-2026-43707, CVE-2026-43705, CVE-2026-43701, CVE-2026-43699, CVE-2026-43676, CVE-2026-43663, CVE-2026-39872, CVE-2026-28871, CVE-2026-28861, CVE-2026-28859, CVE-2026-28857, CVE-2026-20691, CVE-2026-20676, CVE-2026-20665, CVE-2026-20664, CVE-2026-20652, CVE-2026-20644, CVE-2026-20643, CVE-2026-20636, CVE-2026-20635, CVE-2026-20608, CVE-2025-46299, CVE-2025-43511, CVE-2025-43457, CVE-2025-43441, CVE-2025-43438, CVE-2025-43433, CVE-2025-43214, CVE-2025-43213, CVE-2025-31277, CVE-2025-31223, CVE-2024-4367 and CVE-2023-43010.
- Fixed xorg-server security issues CVE-2026-93536, CVE-2026-93524, CVE-2026-93523, CVE-2026-93522, CVE-2026-93521, CVE-2026-93520, CVE-2026-93519, CVE-2026-93518, CVE-2026-93517, CVE-2026-93516, CVE-2026-93515, CVE-2026-88812, CVE-2026-109904, CVE-2026-109903, CVE-2026-109096, CVE-2026-109095, CVE-2026-109094, CVE-2026-109093, CVE-2026-109092 and CVE-2026-109091.
- Fixed kernel vulnerability CVE-2026-145930 ("DirtyWrap").

## Resolved Issues

- **App Management**

	- Fixed potential app installation failures caused by UMS authentication tokens expiring during downloads. The token is now refreshed before the download if its remaining validity is below the configured threshold (configurable via update.auth_token_min_validity, default: 3600 seconds).
	- Fixed download failures of apps assigned via UMS during initial startup when the connection to UMS was not yet fully established.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is managed, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.
- **Chromium**
	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DisplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and power off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-12-15 - [12.11.0 PR1](https://app.igel.com/app/base_system/12.11.0+1)

```
The new BUILD 12.11.0 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 26.1.6-1~bpo13+1igel1790658689   |
| VDPAU Library Version                     | 1.5-3+b1                         |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1794578679           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1794578752            |
| Kernel                                    | 6.18.56 #mainline-lxos12-g1795438360     |
| Xorg X11 Server                           | 21.1.25-2igel1793870915          |
| Lightdm Graphical Login Manager           | 1.32.0-6igel1782303864           |
| ISC DHCP Client                           | 4.4.3-P1-8                       |
| Python3                                   | 3.13.5                           |
| Virtualbox Guest Utils                    | 7.2.20-dfsg-2igel1790917934      |
| Virtualbox X11 Guest Utils                | 7.2.20-dfsg-2igel1790917934      |
| Open VM Tools                             | 12.5.0-2+deb13u1                 |
| Open VM Desktop Tools                     | 12.5.0-2+deb13u1                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.11.0

## New Features

- **IGEL Desktop**

	- Added option to group open Horizon windows of the same application under a single taskbar entry.
	- Extended `windowmanager.wm%.variables.tasklist_sort_order` with new value "Combine Horizon applications" on page "User Interface > Desktop > Taskbar Items".
	- Added periodic re-display of disclaimer dialog while the login screen is visible. The user has to acknowledge again before the endpoint can be accessed. The default timeout is 120 seconds.
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| Show disclaimer again on login screen after (in seconds) | userinterface.disclaimer.login_timeout | 120 (default) |

```
- **SSO**

	- Added QR code-based passkey (FIDO2) support for IGEL Single Sign-On with Microsoft Entra ID, allowing users to sign in to and unlock their desktop with a smartphone (requires Bluetooth).

## Security Fixes

- Fixed parted security issues CVE-2026-89088 and CVE-2026-89085.
- Fixed vim security issues CVE-2026-73078, CVE-2026-73077, CVE-2026-73076, CVE-2026-73073, CVE-2026-73072, CVE-2026-59858, CVE-2026-59857, CVE-2026-59856, CVE-2026-57456, CVE-2026-57455, CVE-2026-57452, CVE-2026-55895, CVE-2026-55892, CVE-2026-55693, CVE-2026-52860, CVE-2026-52859, CVE-2026-52858, CVE-2026-47167, CVE-2026-47162, CVE-2026-46483, CVE-2026-45130, CVE-2026-44656, CVE-2026-43961, CVE-2026-42307, CVE-2026-41411, CVE-2026-39881, CVE-2026-35177, CVE-2026-34982, CVE-2026-33412, CVE-2026-32249, CVE-2026-28422, CVE-2026-28421, CVE-2026-28420, CVE-2026-28419, CVE-2026-28418, CVE-2026-28417, CVE-2026-26269, CVE-2026-25749, CVE-2025-53906 and CVE-2025-53905.
- Fixed bind9 security issues CVE-2026-97313, CVE-2026-96888, CVE-2026-94300 and CVE-2026-19630.
- Fixed glibc security issues CVE-2026-97399, CVE-2026-95818, CVE-2026-89092, CVE-2026-86805, CVE-2026-8674, CVE-2026-80489, CVE-2026-77117, CVE-2026-6791, CVE-2026-6368, CVE-2026-6238, CVE-2026-5435, CVE-2026-19542, CVE-2026-19499 and CVE-2026-18374.
- Fixed expat security issues CVE-2026-93990, CVE-2026-77214, CVE-2026-76957, CVE-2026-76956, CVE-2026-76641, CVE-2026-72522, CVE-2026-66046 and CVE-2026-102633.
- Fixed freetype security issue CVE-2026-95512.
- Fixed gpgme1.0 security issue CVE-2026-129975.
- Fixed krb5 security issues CVE-2026-71200, CVE-2026-71199, CVE-2026-119079, CVE-2026-11850, CVE-2026-118380, CVE-2026-112323, CVE-2026-112322, CVE-2026-112321, CVE-2026-112320, CVE-2026-112319, CVE-2026-112318, CVE-2026-112317, CVE-2026-112316, CVE-2026-112315, CVE-2026-112314, CVE-2026-111423, CVE-2026-107884 and CVE-2026-107364.
- Fixed jpeg-xl security issue CVE-2026-52584.
- Fixed zlib security issues CVE-2026-85091 and CVE-2026-27171.
- Fixed nghttp2 security issue CVE-2026-58055.
- Fixed libzstd security issue CVE-2026-124851.
- Fixed rsync security issue CVE-2026-119741.
- Fixed cifs-utils security issues CVE-2026-12505 and CVE-2026-104715.
- Fixed spice-vdagent security issues CVE-2026-57966 and CVE-2026-57965.
- Fixed webkit2gtk security issues CVE-2026-112599, CVE-2026-112615, CVE-2026-112623, CVE-2026-112626, CVE-2026-112637, CVE-2026-112639, CVE-2026-112640, CVE-2026-112651, CVE-2026-112653, CVE-2026-112654, CVE-2026-112655, CVE-2026-112666, CVE-2026-112673, CVE-2026-112684, CVE-2026-112686, CVE-2026-112693, CVE-2026-112695, CVE-2026-113897, CVE-2026-113901, CVE-2026-113903, CVE-2026-113904, CVE-2026-86922, CVE-2026-86973, CVE-2026-86974, CVE-2026-86985 and CVE-2026-86986.
- Fixed wpewebkit security issues CVE-2026-112599, CVE-2026-112615, CVE-2026-112623, CVE-2026-112626, CVE-2026-112637, CVE-2026-112639, CVE-2026-112640, CVE-2026-112651, CVE-2026-112653, CVE-2026-112654, CVE-2026-112655, CVE-2026-112666, CVE-2026-112673, CVE-2026-112684, CVE-2026-112686, CVE-2026-112693, CVE-2026-112695, CVE-2026-113897, CVE-2026-113901, CVE-2026-113903, CVE-2026-113904, CVE-2026-86922, CVE-2026-86973, CVE-2026-86974, CVE-2026-86985 and CVE-2026-86986.

## Resolved Issues

- **Setup Assistant**

	- Fixed unexpected reboot during onboarding with Setup Assistant.

- **IGEL Desktop**

	- Fixed occasional appearance of login mask before disclaimer was accepted.
	- Fixed window manager crash when using screen reader.

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is managed, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.
- Due to the base system upgrade to Debian Trixie, IAFI versions 1.7.2 and earlier are no longer compatible with the new base system.
- Enabling or disabling device encryption may take longer on IGEL OS 12.11 than on earlier versions. The increase depends on the hardware used and may be more noticeable on slower devices.

- **OSC Installer**

	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- The network tray app does not display information about bonded network interfaces.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DisplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and power off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.
	- With certain monitors, switching from DP to HDMI on the Lenovo Neo 55q Gen 6 (Krackan Point) sometimes causes the system to reboot.
	- Multi-touch functionality not available for Blue Line Touch Monitor OP215.
	- The system can freeze when rotating a monitor in a multi-monitor configuration on HP EliteDesk 7 G1a devices.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	- Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	- Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.

- **BIOS**

	- On the Lenovo ThinkEdge SE50a Gen1, the ThinkLMI interface is not supported. This means getting/setting BIOS settings does not work. BIOS updates are supported.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-12-03 - [12.11.0](https://app.igel.com/app/base_system/12.11.0)

```
The new BUILD 12.11.0 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 26.1.6-1~bpo13+1igel1790658689   |
| VDPAU Library Version                     | 1.5-3+b1                         |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1794578679           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1794578752            |
| Kernel                                    | 6.18.56 #mainline-lxos12-g1795438360     |
| Xorg X11 Server                           | 21.1.25-2igel1793870915          |
| Lightdm Graphical Login Manager           | 1.32.0-6igel1782303864           |
| ISC DHCP Client                           | 4.4.3-P1-8                       |
| Python3                                   | 3.13.5                           |
| Virtualbox Guest Utils                    | 7.2.20-dfsg-2igel1790917934      |
| Virtualbox X11 Guest Utils                | 7.2.20-dfsg-2igel1790917934      |
| Open VM Tools                             | 12.5.0-2+deb13u1                 |
| Open VM Desktop Tools                     | 12.5.0-2+deb13u1                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.10.0

## New Features

- Replaced the on-screen keyboard Florence with Onboard in base system.
	- New parameters:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Hide quit button` | `userinterface.softkeyboard.disable_quit` | bool | false *Default* / true |
| `Hide on physical key press` | `userinterface.softkeyboard.hide_on_physical_key_press` | bool | false *Default* / true |
| `Auto-show pause after key press` | `userinterface.softkeyboard.hide_on_physical_key_press_pause` | integer | 0 *Default* |

```
- Added translation support for all notifications shown by the local app portal.
- Added support for mapping Windows printer driver names for Citrix and RDP/AVD when adding printers via the Printer Tray app. The following existing parameters are used:
	- `app.cups_printing.print.cups.printer%.map_avd`
	- `app.cups_printing.print.cups.printer%.avd_printer_driver`
	- `app.cups_printing.print.cups.printer%.map_ica`
	- `app.cups_printing.print.cups.printer%.windows_driver.printerdriver`
- Added support for custom animated boot animations via animated GIF files.
- Upgraded IGEL OS to Debian 13 (Trixie) LTS. Backward compatibility with existing App releases is ensured by an additional compatibility App that is installed automatically.
- Updated kernel to version 6.18.56.
- Added TPM-based device encryption support for HP EliteBook 6 G2a 14-inch and 16-inch Notebooks. Secure Boot must be enabled. (requires 12.10.0 PR1 and above; downgrades below 12.10.0 PR1 are not supported)
- Added support for USB-connected FIDO2 security keys, such as YubiKey, in IGEL Single Sign-On with Microsoft Entra ID as the identity provider (IdP), allowing users to sign in and unlock their screen according to their organization's authentication policy.
- Added an option to suspend system without logging off
```

| Parameter | Registry | Setup Page | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| `Suspend without logging off` | `system.suspend_options.suspend_without_logoff` | System -> Power Options -> System | bool | enabled / disabled (default) |

```
- Added registry options for configuring the userspace out-of-memory (OOM) killer.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Processes to exclude from OOM handling (dangerous)` | `system.memory.earlyoom.ignore_processes` | string | empty *Default* |
| `Available memory threshold for SIGTERM (%)` | `system.memory.earlyoom.mem_term_percent` | integer | 10 *Default* |
| `Available memory threshold for SIGKILL (%)` | `system.memory.earlyoom.mem_kill_percent` | integer | 5 *Default* |
| `Free swap threshold for SIGTERM (%)` | `system.memory.earlyoom.swap_term_percent` | integer | 10 *Default* |
| `Free swap threshold for SIGKILL (%)` | `system.memory.earlyoom.swap_kill_percent` | integer | 5 *Default* |
| `Process names that earlyoom avoids terminating` | `system.memory.earlyoom.avoid_processes` | string | empty *Default* |
| `Additional processes to terminate first` | `system.memory.earlyoom.prefer_processes` | string | empty *Default* |

```
- Added Device Encryption Mode and Device Encryption State to the Hardware section of the About tool.
- Improved TPM-based device encryption support to be more generic, reducing its dependence on the specific device model. Requires TPM 2.0 and enabled Secure Boot.
- **OSC Installer**
	- Added: Boot menu of the OSC image now displays the IGEL OS version that will be installed.
- **UD Pocket**
	- Added support for UD Pocket Licensing (UDL) for devices with serial numbers starting from K086730001, including license expiration warnings.
- **App Management**
	- Added a parameter to disable default repositories. The parameter disables all repositories with a priority of 110 or lower, built-in repositories, and repositories provided by UMS as an update proxy.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Update | `Disable default repositories` | `update.disable_default_repos` | bool | enabled / *disabled* (default) |

```
- **Network**

	- Updated libproxy to version 0.5.9, thus adding support for downloading PAC files via HTTPS
	- Added the following parameter for network bond configuration:
```

| Parameter | Registry | Range | Value | Type |
| ------ | ------ | ------ | ------ | ------ |
| `Autoconnect retries` | `network.interfaces.bonding.bond%.autoconnect_retries` | [active][backup][all] | -1 *Default* | integer |
| `Fail-over MAC` | `network.interfaces.bonding.bond%.fail_over_mac` | [none] | *none* |  |
| `Primary reselect` | `network.interfaces.bonding.bond%.primary_reselect` | [active][follow] | *always* |  |
| `ARP validate` | `network.interfaces.bonding.bond%.arp_validate` | [always] | *none* |  |
| `Deliver traffic on inactive slaves` | `network.interfaces.bonding.bond%.all_slaves_active` | [better][failure] | enabled / *disabled* (default) | bool |
| `Bond options (fallback)` | `network.interfaces.bonding.bond%.bond_options` | [none] | empty *Default* | string |

```
	- Added kernel support for legacy iptables.

- **WiFi**

	- Added possibility in tray application to connect to unmanaged wireless enterprise networks.
		- New parameters:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| `Show unmanaged enterprise networks` | `network.interfaces.wirelesslan.device0.show_unmanaged_enterprise_ssids` | false *Default* / true |
| `Allow saving credentials` | `network.interfaces.wirelesslan.device0.allow_saving_credentials` | never *Default* / permanent |

```
	- Added thirdparty mediatek mt76 WiFi drivers and added a registry key to use them (not in use on default)
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Prefer thirdparty WLAN mediatek mt76 driver instead of in kernel one.` | `network.drivers.mediatek.prefer_thirdparty_mt76` | [Auto][Yes][No] | *Auto* |

```
	- Added an option to use in-kernel Realtek rtw89 WiFi drivers instead of the default thirdparty drivers (thirdparty drivers remain the default)
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Prefer thirdparty WLAN rtw89 driver instead of in kernel one.` | `network.drivers.realtek.prefer_thirdparty_rtw89` | [Auto][Yes][No] | *Auto* |

```
- **HID**

	- Added: Enabling the touchscreen without changing the touchscreen driver no longer requires a reboot.
	- Added: When changing the touchscreen driver, the system automatically reboots after 10 seconds unless the user cancels the reboot.

- **Setup Assistant**

	- Added NTP time server configuration during onboarding of a device.

- **VirtualBox**

	- Added IGEL OS service for shared clipboard functionality on SINA Workstation.

- **Audio**

	- Added the ability to set the default audio device based on rules set in the setup.
		- Each rule has a priority and the rule with the highest priority that matches an available audio device gets applied.
		- Rules get applied if either, the rules change, or an audio device was added or removed.
		- Existing ways to set the default audio device (force default after reboot and default port selector) are still supported, but the new rules, if set, take priority over the old ways.
		- To get a list of all available devices on the current system `igel-default-sound-setter --list` can be called, which returns a list grouped by input and output devices.
		- New parameters:
```

| IGEL Setup | Parameter | Registry | Type | Value | Range |
| ------ | ------ | ------ | ------ | ------ | ------ |
| Devices > Audio > Options | `Profile` | `userinterface.sound.default_input.rules%.device_profile` | string | empty *Default* |  |
| Devices > Audio > Options | `Priority` | `userinterface.sound.default_output.rules%.priority` | integer | empty *Default* |  |
| Devices > Audio > Options | `Type` | `userinterface.sound.default_output.rules%.type` |  |  | [Class][Device] |
| Devices > Audio > Options | `Class` | `userinterface.sound.default_output.rules%.class` |  |  | [HDMI / DisplayPort][Speakers][Headphones] |
| Devices > Audio > Options | `Card` | `userinterface.sound.default_output.rules%.device_card` | string | empty *Default* |  |
| Devices > Audio > Options | `Port` | `userinterface.sound.default_output.rules%.device_port` | string | empty *Default* |  |
| Devices > Audio > Options | `Profile` | `userinterface.sound.default_output.rules%.device_profile` | string | empty *Default* |  |
| Devices > Audio > Options | `Priority` | `userinterface.sound.default_input.rules%.priority` | integer | empty *Default* |  |
| Devices > Audio > Options | `Type` | `userinterface.sound.default_input.rules%.type` |  |  | [Class][Device] |
| Devices > Audio > Options | `Class` | `userinterface.sound.default_input.rules%.class` |  | *auto* | [Microphone][Headset microphone] |
| Devices > Audio > Options | `Card` | `userinterface.sound.default_input.rules%.device_card` | string | empty *Default* |  |
| Devices > Audio > Options | `Port` | `userinterface.sound.default_input.rules%.device_port` | string | empty *Default* |  |

```
	- Added information to the user that igel-default-setter must be run as user when invoking as root.

- **Evidian**

	- Added support for Evidian EAM Client app retrieving additional Kerberos ticket.
	- Added support for login with HID keyboard wedge readers and Evidian EAM Client application.
	- Added support for Evidian EAM Client username and password login.

- **Hardware**

	- Added hardware support for LENOVO ThinkCentre neo 55q Gen 6
	- Added hardware support for HP EliteBook 6 G2a 14 inch (AMD)
	- Added hardware support for HP EliteBook 6 G2a 16 inch (AMD)
	- Added hardware support of Lenovo ThinkPad L16 Gen 3 (Intel).
		- Added special function key support:
		- F1: Volume mute
		- F2: Volume down
		- F3: Volume up
		- F4: Microphone mute
		- F5: Brightness down
		- F6: Brightness up
		- F7: Display configuration
		- F8: Mode (power)
		- F9: Screenshot (+CTRL)
		- F10: Snipping tool (+CTRL)
		- F12: Jump to browser URL (+CTRL)
		- Added WWAN support for RW101R-GL on Lenovo ThinkPad L16 Gen 3 (Intel).
	- Added hardware support for LENOVO ThinkPad L14 Gen 7 (Intel).
		- Added special function key support for LENOVO ThinkPad L14 Gen 7 (Intel):
		- F1: Volume mute
		- F2: Volume down
		- F3: Volume up
		- F4: Microphone mute
		- F5: Brightness down
		- F6: Brightness up
		- F7: Display configuration
		- F8: Mode (power)
		- F9: Screenshot (+CTRL)
		- F10: Snipping tool (+CTRL)
		- F12: Jump to browser URL (+CTRL)
		- Added WWAN support for RW101R-GL on LENOVO ThinkPad L14 Gen 7 (Intel).
	- Added hardware support for HP EliteBook 6 G2a 16 inch Notebook Thin Client
	- Added hardware support for LENOVO ThinkEdge SE10n Gen2
	- Added hardware support for HP EliteBook 6 G2a 14 inch Notebook Thin Client
	- Added hardware support for LENOVO ThinkEdge SE60n Gen2
	- Added support for Blue Line FPC-3100 M.
	- Added a registry option to perform full DisplayPort MST re-initialization after resume. This can resolve LG monitors remaining black in a DisplayPort daisy-chain configuration after a suspend/resume cycle. Set the registry key below to true to enable the workaround.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Perform full DP MST re-initialization at resume.` | `x.drivers.intel.dp_mst_teardown_quirk` | [Auto][True][False] | *Auto* |

```
	- Added support of Blue Line HMI OP215 J6412.
	- Added a parameter to configure the Intel DSP driver for the ClearCube CD7042.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Force the audio DSP driver. Use "Legacy HD-Audio" when the auto-detected driver fails to create a sound card.` | `system.sound_driver.snd_intel_dspcfg.dsp_driver` | [Default][Legacy HD-Audio][Intel SST][Intel SOF][Intel AVS] | *Default* |

```
	- Added hardware support of Lenovo ThinkCentre neo 50q Gen 7.
	- Added support for detecting ClearCube CD7042/44 devices.
	- Changed the Intel audio DSP driver to "Legacy" on ClearCube CD7042/44 devices.

- **Remote Management**

	- Restricted execution of the rmagent-pull-appauthtoken command to privileged users: The command is now refused when invoked by a non-privileged user.
	- UMS jobs (reboot, shutdown) can now be configured to run only once the device has been idle for a configured time.
		- The idle time is set via registry key `services.hooksd.idle_minutes`, 15 minutes by default.
		- If the device does not become idle within the configured timeout (up to 168 hours / 1 week), the job is discarded and does not run.
		- A UMS version that supports this feature is required.
	- Improved stability for UMS jobs in case of network issues.
	- Added remote management support for IMH-Scale, VM export and status commands
	- Added: The verbosity of the log of the IGEL remote management agent is now configurable. By default the agent logs error, warning and informational messages only.
	- Debug logging is switched on with the existing registry parameter `debug.remotemanager.enable`. The change takes effect immediately: the device does not have to be restarted and the agent keeps its connection to the UMS.
	- Debug messages are no longer mixed into the system journal. They are written into the separate log files `/var/log/igel-rmagent-debug.log` and `/var/log/igel-rmagent-wsc-debug.log`. Each of these files is rotated automatically as soon as it exceeds 1 MB, so debug logging cannot fill up the device flash.
	- Every log message now carries the local date and time with microsecond precision, together with the id and the name of the writing thread. This allows support to correlate the agent log with the system journal and with the logs of other components.
	- New local commands allow administrators and support to inspect and change the runtime options of the running agent: `rmagent-list-options`, `rmagent-get-option --name <NAME>` and `rmagent-set-option --name <NAME> --value <VALUE>`. Currently the option `log.level` is available, with the values `err`, `warning`, `info` and `debug`.
	- A log level set with `rmagent-set-option` is temporary. After a restart of the agent the value of the registry parameter `debug.remotemanager.enable` applies again.

- **Accessibility**

	- Added DPI settings to the Accessibility Tray App.
	- Affected parameters: `x.xserver0.dpi` and `x.server0.auto_dpi`

- **Dual Boot BC/DR (IGEL OS)**

	- Added automatic detection and boot of an IGEL UD Pocket connected via USB, without requiring manual configuration or user interaction. When a UD Pocket is connected, it boots automatically as part of the normal startup process. Otherwise, startup behavior remains unchanged.
	- Improved GRUB reliability and operational behavior.

- **IGEL Desktop**

	- Added a D-Bus API for the Display Configuration.
	- Added the parameter `windowmanager.wm%.variables.clicktofocus_unfocusonleave` to control the unfocus behavior of windows when `windowmanager.wm%.variables.clicktofocus` is not set.
```

| Parameter | Registry | Type | Value | Tooltip |
| ------ | ------ | ------ | ------ | ------ |
| `Unfocus window when leaving window with mouse.` | `windowmanager.wm%.variables.clicktofocus_unfocusonleave` | bool | disabled *Default* / enabled | When turned on, the current window gets unfocused when the mouse cursor leaves the current window. Only used when `windowmanager.wm%.variables.clicktofocus` is set to false. |

```
	- Added a password visibility toggle for password and PIN fields in the Active Directory/Kerberos and Local User logon and screen lock dialogs. The toggle can be configured using the following parameter:
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security > Logon > Local User | Show password visibility toggle button | sessions.xlock0.options.show_password_toggle | false(default)/true |
| Security > Logon > Active Directory/Kerberos |  |  |  |

```

	- Added a parameter to activate mirror mode for all connected displays.
```

| Parameter | Registry | Type | Value | Tooltip |
| ------ | ------ | ------ | ------ | ------ |
| `Force mirror mode for all connected displays` | `x.xserver0.mirror_all` | bool | enabled / *disabled* (default) | `When enabled, forces the display layout into mirror mode, equivalent to activating the mirror mode from the tray application` |

```
	- Added support for showing tray applications via hotkey when not shown in tray panel.
	- Added the parameter `userinterface.system_tray.memory_mode` to control the memory usage of tray applications.
```

| Parameter | Registry | Type | Value | Tooltip |
| ------ | ------ | ------ | ------ | ------ |
| `Memory Mode` | `userinterface.system_tray.memory_mode` | string | performance *Default* / save memory | In the 'Save Memory' mode the system tray will consume less memory, but opening a system tray window will take slightly longer |

```
	- Added WEBKIT_DISABLE_DMABUF_RENDERER=1 and WEBKIT_DISABLE_COMPOSITING_MODE=1 to environment for better memory usage and performance
	- Added a parameter to turn on mutter debug output.
```

| Parameter | Registry | Type | Value | Tooltip |
| ------ | ------ | ------ | ------ | ------ |
| `Enable mutter debug` | `windowmanager.wm0.variables.enable_mutter_debug` | bool | enabled / *disabled* (default) | `Sets the environment variable MUTTER_DEBUG=all` |

```
- **IMC**

	- Added support for IGEL Managed Container (IMC) app.

- **Mobile Broadband**

	- Added Quectel EM160R-GL Gen2, Quectel EM061K-GL and Quectel RM520N-GL WWAN support for Lenovo T14 Gen 5 series.
	- Added a new setup parameter `network.interfaces.mobile_broadband.lenovo_unlock_impl` that can be used to switch between the two unlock tool implementations.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Lenovo unlock tool implementation`  |  `network.interfaces.mobile_broadband.lenovo_unlock_impl`  |  [Auto][Private (IGEL-specific, legacy)][Public (Github-based, preferred)]  |  *Auto*  |

```
	- Added Quectel EM061K-GL and Quectel RM520N-GL WWAN support for Lenovo T14s Gen 5 Intel series.
	- Added Rolling Wireless RW101R-GL / Foxconn/Qualcomm Snapdragon X12 WWAN support for Lenovo ThinkPad L16 Gen 3 series.
	- Added Rolling Wireless RW101R-GL / Foxconn/Qualcomm Snapdragon X12 WWAN support for Lenovo ThinkPad L14 Gen 7 series.
	- Added Rolling Wireless RW101R-GL / Foxconn/Qualcomm Snapdragon X12 WWAN support for Lenovo ThinkEdge SE10n Gen 2 series.

## Security Fixes

- Fixed librsvg security issue CVE-2026-96889.
- Fixed python3.13 security issues CVE-2026-9669, CVE-2026-8328, CVE-2026-7774, CVE-2026-6879, CVE-2026-6019, CVE-2026-4360, CVE-2026-3446, CVE-2026-3276, CVE-2026-1502, CVE-2026-11972, CVE-2026-11940 and CVE-2026-0864.
- Fixed xdg-dbus-proxy security issues CVE-2026-94422 and CVE-2026-93676.
- Fixed xorg-server security issues CVE-2026-93536, CVE-2026-93524, CVE-2026-93523, CVE-2026-93522, CVE-2026-93521, CVE-2026-93520, CVE-2026-93519, CVE-2026-93518, CVE-2026-93517, CVE-2026-93516, CVE-2026-93515 and CVE-2026-88812.
- Fixed curl security issues CVE-2026-92392, CVE-2026-8927, CVE-2026-8924, CVE-2026-8286, CVE-2026-6429, CVE-2026-6276, CVE-2026-6253, CVE-2026-5545, CVE-2026-4873, CVE-2026-3805 and CVE-2026-1965.
- Fixed qemu security issues CVE-2026-9238, CVE-2026-8348, CVE-2026-8343, CVE-2026-8341, CVE-2026-66022, CVE-2026-66021, CVE-2026-65929, CVE-2026-65928, CVE-2026-6502, CVE-2026-6425, CVE-2026-63323, CVE-2026-63322, CVE-2026-63321, CVE-2026-63320, CVE-2026-63319, CVE-2026-63318, CVE-2026-63110, CVE-2026-63109, CVE-2026-61476, CVE-2026-61475, CVE-2026-61406, CVE-2026-61405, CVE-2026-61404, CVE-2026-61402, CVE-2026-58582, CVE-2026-58581, CVE-2026-5763, CVE-2026-5761, CVE-2026-5744, CVE-2026-50626, CVE-2026-50624, CVE-2026-48915, CVE-2026-48914, CVE-2026-48004, CVE-2026-48003, CVE-2026-48002, CVE-2026-41440, CVE-2026-41439, CVE-2026-41438, CVE-2026-41437, CVE-2026-41436, CVE-2026-41435, CVE-2026-3890, CVE-2026-3886, CVE-2026-3842, CVE-2026-3196, CVE-2026-3195, CVE-2026-2243, CVE-2026-18054, CVE-2026-17516, CVE-2026-16457, CVE-2026-16288, CVE-2026-16043, CVE-2026-15705, CVE-2026-15578, CVE-2026-15264 and CVE-2026-0665.
- Fixed openvpn security issues CVE-2026-88964 and CVE-2026-84790.
- Fixed bluez security issue CVE-2026-85218.
- Fixed gst-plugins-base1.0 security issue CVE-2026-85150.
- Fixed openssl security issues CVE-2026-84784, CVE-2026-84782, CVE-2026-77696, CVE-2026-75806, CVE-2026-75805, CVE-2026-75804, CVE-2026-72897, CVE-2026-63075, CVE-2026-63073, CVE-2026-54875, CVE-2026-54873, CVE-2026-54872, CVE-2026-42772, CVE-2026-42769, CVE-2026-42768, CVE-2026-42764, CVE-2026-35191, CVE-2026-35189, CVE-2026-34183, CVE-2026-34181, CVE-2026-2673, CVE-2026-18798, CVE-2026-14457 and CVE-2026-14456.
- Fixed ffmpeg security issue CVE-2026-8461.
- Fixed perl security issues CVE-2026-8376, CVE-2026-7017, CVE-2026-7010, CVE-2026-57433, CVE-2026-57432, CVE-2026-48962, CVE-2026-48961, CVE-2026-48959, CVE-2026-42497, CVE-2026-42496, CVE-2026-13221 and CVE-2026-12087.
- Fixed bind9 security issues CVE-2026-81736, CVE-2026-81563, CVE-2026-80274, CVE-2026-77692, CVE-2026-77119, CVE-2026-76163, CVE-2026-75029, CVE-2026-5947, CVE-2026-3593, CVE-2026-3591, CVE-2026-3119, CVE-2026-3104, CVE-2026-19668, CVE-2026-19667, CVE-2026-19666, CVE-2026-19662 and CVE-2026-19033.
- Fixed rsyslog security issues CVE-2026-78002, CVE-2026-61548, CVE-2026-19654 and CVE-2026-1965.
- Fixed rsync security issues CVE-2026-70464, CVE-2026-70463, CVE-2026-70462, CVE-2026-70461, CVE-2026-70460, CVE-2026-70459, CVE-2026-70458, CVE-2026-70457, CVE-2026-70456, CVE-2026-70455, CVE-2026-70454, CVE-2026-70453, CVE-2026-70452, CVE-2026-53803, CVE-2026-53802, CVE-2026-53801, CVE-2026-53800, CVE-2026-53799, CVE-2026-53798, CVE-2026-53797, CVE-2026-53796, CVE-2026-53795, CVE-2026-53794, CVE-2026-53793, CVE-2026-53792, CVE-2026-53791, CVE-2026-53790, CVE-2026-53789, CVE-2026-53788, CVE-2026-53786, CVE-2026-53785, CVE-2026-53784, CVE-2026-53783 and CVE-2026-41035.
- Fixed samba security issues CVE-2026-6949, CVE-2026-58224, CVE-2026-58222, CVE-2026-58221, CVE-2026-58218, CVE-2026-58216 and CVE-2026-1933.
- Fixed nano security issues CVE-2026-6843 and CVE-2026-6842.
- Fixed libssh2 security issues CVE-2026-66035, CVE-2026-66033, CVE-2026-55200 and CVE-2026-55199.
- Fixed libevent security issues CVE-2026-63388, CVE-2026-63387, CVE-2026-63385, CVE-2026-63384, CVE-2026-63383, CVE-2026-63382, CVE-2026-63381 and CVE-2026-63379.
- Fixed libssh security issues CVE-2026-59850, CVE-2026-59849, CVE-2026-59848, CVE-2026-59847, CVE-2026-59846, CVE-2026-59845, CVE-2026-59844, CVE-2026-59843, CVE-2026-3731, CVE-2026-15370, CVE-2026-0968, CVE-2026-0967, CVE-2026-0966, CVE-2026-0965 and CVE-2026-0964.
- Fixed glibc security issues CVE-2026-5928 and CVE-2026-5450.
- Fixed glib2.0 security issues CVE-2026-58016, CVE-2026-58015, CVE-2026-58014, CVE-2026-58013, CVE-2026-58012, CVE-2026-58011, CVE-2026-58010, CVE-2026-16118, CVE-2026-15588, CVE-2026-1489, CVE-2026-1485, CVE-2026-1484 and CVE-2026-0988.
- Fixed ntfs-3g security issues CVE-2026-56136, CVE-2026-56135, CVE-2026-46572, CVE-2026-46571, CVE-2026-46570, CVE-2026-46569, CVE-2026-42618, CVE-2026-42617 and CVE-2026-42616.
- Fixed expat security issues CVE-2026-56132, CVE-2026-45186, CVE-2026-41080, CVE-2026-32778, CVE-2026-32777, CVE-2026-32776, CVE-2026-25210 and CVE-2026-24515.
- Fixed dhcpcd security issues CVE-2026-56117, CVE-2026-56116, CVE-2026-56114, CVE-2026-56113 and CVE-2026-14258.
- Fixed gnutls28 security issues CVE-2026-5419, CVE-2026-5260, CVE-2026-42015, CVE-2026-42014, CVE-2026-42013, CVE-2026-42012, CVE-2026-42011, CVE-2026-42010, CVE-2026-42009, CVE-2026-3833, CVE-2026-3832, CVE-2026-33846 and CVE-2026-33845.
- Fixed cjose security issues CVE-2026-53939 and CVE-2026-53938.
- Fixed libpng1.6 security issue CVE-2026-46675.
- Fixed python-idna security issue CVE-2026-45409.
- Fixed webkit2gtk security issues CVE-2026-43745, CVE-2026-43742, CVE-2026-43740, CVE-2026-43734, CVE-2026-43732, CVE-2026-43731, CVE-2026-43727, CVE-2026-43726, CVE-2026-43725, CVE-2026-43721, CVE-2026-43720, CVE-2026-43716, CVE-2026-43715, CVE-2026-43713, CVE-2026-43712, CVE-2026-43707, CVE-2026-43705, CVE-2026-43701, CVE-2026-43699, CVE-2026-43676, CVE-2026-4367, CVE-2026-43663, CVE-2026-39872, CVE-2026-28871, CVE-2026-28861, CVE-2026-28859, CVE-2026-28857, CVE-2026-20691, CVE-2026-20665, CVE-2026-20664 and CVE-2026-20643.
- Fixed wpewebkit security issues CVE-2026-43745, CVE-2026-43742, CVE-2026-43740, CVE-2026-43734, CVE-2026-43732, CVE-2026-43731, CVE-2026-43727, CVE-2026-43726, CVE-2026-43725, CVE-2026-43721, CVE-2026-43720, CVE-2026-43716, CVE-2026-43715, CVE-2026-43713, CVE-2026-43712, CVE-2026-43707, CVE-2026-43705, CVE-2026-43701, CVE-2026-43699, CVE-2026-43676, CVE-2026-4367, CVE-2026-43663, CVE-2026-39872, CVE-2026-28871, CVE-2026-28861, CVE-2026-28859, CVE-2026-28857, CVE-2026-20691, CVE-2026-20676, CVE-2026-20665, CVE-2026-20664, CVE-2026-20652, CVE-2026-20644, CVE-2026-20643, CVE-2026-20636, CVE-2026-20635 and CVE-2026-20608.
- Fixed libxpm security issue CVE-2026-4367.
- Fixed lcms2 security issue CVE-2026-42798.
- Fixed pillow security issues CVE-2026-42311, CVE-2026-42310, CVE-2026-42308, CVE-2026-40192 and CVE-2026-25990.
- Fixed gzip security issues CVE-2026-41992 and CVE-2026-41991.
- Fixed bubblewrap security issue CVE-2026-41163.
- Fixed haveged security issue CVE-2026-4105.
- Fixed systemd security issues CVE-2026-4105, CVE-2026-40226, CVE-2026-40225 and CVE-2026-29111.
- Fixed jq security issue CVE-2026-40612.
- Fixed ngtcp2 security issue CVE-2026-40170.
- Fixed ghostscript security issues CVE-2026-39919, CVE-2026-103226 and CVE-2026-101258.
- Fixed gst-plugins-good1.0 security issues CVE-2026-39044, CVE-2026-39043 and CVE-2026-1940.
- Fixed mbedtls security issues CVE-2026-34876, CVE-2026-34875, CVE-2026-34874, CVE-2026-34873, CVE-2026-34872, CVE-2026-25835 and CVE-2026-25834.
- Fixed util-linux security issues CVE-2026-3184 and CVE-2026-27456.
- Fixed python-cryptography security issue CVE-2026-26007.
- Fixed freetype security issue CVE-2026-23865.
- Fixed harfbuzz security issue CVE-2026-22693.
- Fixed libwebsockets security issue CVE-2026-19773.
- Fixed jpeg-xl security issue CVE-2026-1837.
- Fixed libarchive security issue CVE-2026-1502.
- Fixed dnsmasq security issues CVE-2026-12969 and CVE-2026-12725.
- Fixed tiff security issue CVE-2026-12912.
- Fixed sqlite3 security issues CVE-2026-11824 and CVE-2026-11822.
- Fixed brotli security issue CVE-2026-111497.
- Fixed opensc security issue CVE-2026-103531.
- Updated GRUB to SBAT Level 6 to meet current Secure Boot requirements.
- Removed the compromised intermediate CA certificate emSign_ECC_Root_CA_-_G3.crt for security reasons.
- Fixed brotli security issue CVE-2026-111497.
- Updated nss to also blacklist compromised eMudhra intermediate CA certificates.

- **Network**

	- Fixed security issues in the privileged networking helper (nm_helper).
	- Fixed shell-argument quoting issues in Wi-Fi BSSID handling that could allow argument/command injection.

- **dual-boot-win**

	- Improved the security of local communication between IGEL OS Dual Boot components by restricting access to privileged service operations. This helps prevent unauthorized local applications from changing boot settings or initiating recovery-related actions.

## Resolved Issues

- CUPS printing app: Fixed the usage of printer queue names containing hyphens.
- Fixed autostart notification of sessions in case session restart is active.
- Fixed Thunar file manager to run in restricted mode by default in IGEL OS. All security restrictions are enforced automatically without requiring command-line flags. Whats's restricted (by design):
	- The IGEL OS file system and user home directory are not accessible from the sidebar;
	- The location bar is read-only (no manual path entry);
	- File creation, renaming and linking are disabled;
	- Context menus (right-click) are disabled;
	- The "Open With" application chooser is disabled;
	- Network browsing is removed;
	- Terminal access is disabled.
- The Thunar file manager sidebar can be configured via setup register keys (used e.g. by MTP app):
```

| Parameter | Registry | Type | Value | Range |
| ------ | ------ | ------ | ------ | ------ |
| `Sidebar Visibility` | `userinterface.fileman.sidebar` | string | *Auto* | [Auto][Off][On] |
| `Directory to add in the sidebar` | `userinterface.fileman.places%.path` | string | empty *Default* |  |
| `Directory's icon path` | `userinterface.fileman.places%.icon` | string | empty *Default* |  |

```
	- `Sidebar Visibility`: The default value makes the sidebar automatically show only when a removable device is connected. When no removable device is being detected while the sidebar is present, a placeholder "(No devices connected)" will be visible.
	- `Directory to add in the sidebar`: allows configuring a shortcut entry in the sidebar "PLACES" section; it is an absolute path to the directory.
	- `Directory's icon path`: (Optional) absolute path to a custom icon (.png, .svg, .ico, .jpg).
- Thunar file manager command-line options changes:
	- -S (--strip_down) is now a no-op (stripped down/restricted mode is the default). Passing -S is accepted silently for backward compatibility.
	- -m, -s, -p, -l (force visibility of menubar, statusbar, sidepane, location bar) remain available and work as before.
	- -i (--limit_folder) and -N (--limit_folder_name) remain available and work as before.
- Fixed the Device Encryption unlock dialog appearing only on the internal display. The dialog is now correctly shown on all connected displays, including external monitors.
- Fixed USB Access Control deny rules not correctly blocking USB storage devices or interface devices such as smart card readers.
- Fixed an issue where Custom Application scripts that start applications in the background could terminate prematurely.
- Fixed unnecessary memory usage by disabling fwupd.service by default, saving approximately 30 MiB of RAM.
- Fixed an issue where the Lid close actions were not executed when the laptop lid was closed.
- Fixed missing notifications when a process had to be stopped due to low memory.
- Fixed detection of multi-GPU devices for display configuration quirks
- Fixed wrong calibration results for ELO Touchscreens which expose a secondary HID mouse interface.
- Fixed boot delay while waiting for network interfaces.
- Fixed unconditional proxy service restart at login.
- Fixed wrong French translation for "Reboot" in shutdown dialog.
- Fixed delay when starting the desktop.
- Fixed Display Configuration dialog not always receiving focus when using hotkeys.
- Fixed intermittent black background while desktop is starting.
- Fixed the timing of TPM PCR-only activation during the boot sequence to prevent unintended resets of device settings in certain configurations.

- **Citrix**

	- Fixed wrong movement of published Citrix applications in maximized state.

- **VMware Horizon**

	- Fixed Horizon windows not being placed on the correct monitor according to the startMonitor configuration.

- **App Management**

	- Fixed IGEL App deployment when `Action after app assignment from UMS` was set to `Nothing` and devices were moved between directories in UMS with different IGEL App assignments.
	- Fixed incorrect display of download progress notifications for custom partitions.
	- Fixed potential installation issue where an app installation could fail because the UMS authentication token expired during the download. The token is now refreshed beforehand if it is about to expire (configurable via update.auth_token_min_validity, default: 3600 seconds).
	- Fixed an issue where apps assigned via UMS could fail to download during initial startup if the connection to the UMS was not yet fully established.

- **Network**

	- Fixed: SCEP renewal could get stuck with a corrupt clientnew.key file
	- Fixed SOCKS5 proxy support.
	- Reverted the default network interface order for Dell Optiplex 3000 devices.
	- Fixed missing Energy Efficient Ethernet (EEE) configuration:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Enable Energy Efficient Ethernet (EEE)` | `network.interfaces.ethernet.device%.enable_eee` | bool | *enabled* (default) / disabled |

```
		- EEE may cause link loss and as a consequence connection loss with certain NIC and switch combinations.
	- Fixed proxy PAC file evaluation results not being applied correctly.
	- Fixed unexpected termination of the configuration monitoring service (igel-dconf-monitor) during reconfiguration.
	- Fixed slow shutdown caused by igel-cntlm.service.
	- Fixed validation of the configured proxy port to accept only an empty value or an integer between 1 and 65535.

- **WiFi**

	- Fixed handling of SSIDs with trailing spaces.

- **Smartcard**

	- Fixed potential hang-up of applications at termination when smart cards are involved. This e.g. happened at unlock of the screen lock with a SafeNet Authentication client based smart card.
	- Fixed OpenSC configuration at boot.
	- Fixed OpenSC selection of a range of card drivers by allowing to specify a comma separated list of drivers in parameter:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| Card drivers | scard.pkcs11.opensc.default.card_drivers | (empty)(default) |

```
- **HID**

	- Fixed issue with HP SmartCard keyboards which needed an extra key press to wake up at boot. Affected models:
		- TPC-C001K
		- SK-2027
	- Fixed issue where the touchscreen was disabled after the Setup Assistant: Microsoft Surface devices can continue to be operated without requiring an external mouse.
	- Fixed mouse cursor disappearing in sessions when a connected touchscreen is powered off or disconnected.
	- Fixed automatic touchscreen activation at boot on Lenovo ThinkEdge SE50a Gen 1 devices when no mouse, touchpad, or other pointing device is connected.
	- Fixed issue where calibration was reset after changing certain touchscreen settings on Microsoft Surface Pro 10.

- **Setup Assistant**

	- Fixed wrong translations in Setup Assistant for external pages not respecting the current selected display language.
	- Fixed screen artifacts shown in Setup Assistant after leaving an external view.
	- Fixed handling of multiple Ethernet devices in the Setup Assistant during first boot.
	- Fixed wrong button bar height in Setup Assistant for external views.

- **Driver**

	- Fixed driver selection for dual-GPU systems by adding a registry key to switch between the amdgpu and modesetting drivers, with modesetting remaining the default.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Use generic modesetting driver for AMDGPU in Dual GPU cases.` | `x.drivers.amdgpu.use_modesetting_for_dual_gpu` | bool | *enabled* (default) / disabled |

```
- **VirtualBox**

	- Fixed a mouse position offset which occurred after adding or removing a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed visual distortions which occurred when adding a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed driver selection for the VMGFX DRM driver by adding a registry option to use modesetting, enabled by default on SINA Workstation virtual machines
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Use generic modesetting driver for VMWare virtual graphics.` | `x.drivers.vmware.use_modesetting` | [Auto][True][False] | *Auto* |

```
- **Audio**

	- Fixed incorrect test sound playback for mono audio output in audio tray app, where "Front Left" was played instead of "Front Center".
	- Fixed incorrect default audio output selection for DisplayPort and HDMI monitors on Amulet Hotkey DX1715 devices.
	- Fixed incomplete or unintended test sound playback when switching between audio output devices in the audio tray app.
	- Fixed audio debug messages appearing during normal operation.
	- Fixed audio volumes not getting reset to profile settings.

- **Hardware**

	- Fixed display resolution limitations on certain monitors by adding an option to ignore the stereo mode flag in the monitor EDID.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Ignore stereo mode flag in EDID` | `x.drivers.kms.ignore_stereo_mode` | [Default][Enabled][Disabled] | *Default* |

```
	- Fixed issue where the system and taskbar remained unresponsive for up to 90 seconds after the first resume following a reboot.
	- Improved the robustness of the license check in case of USB enumeration errors of external LAN devices.
	- Fixed flickering of full-HD webcam (Logitech HD Pro Webcam C920)
	- HP T740 / T755 six display setup: Fixed a memory leak which happened during display reconfiguration or display hotplug.
	- Fixed issue with non-Braille devices being picked up by brltty.
	- Fixed issue for touchscreens where the calibrated values were sometimes lost when the touch input cable was disconnected then re-connected.
	- Fixed an issue where Wake-on-LAN did not work from suspend on Lenovo Neo 55q Gen 6 (Krackan Point).
	- Fixed an issue where some devices, went back to sleep or showed the shutdown dialog after being woken with the power button.
	- Fixed issue that brightness keys were not working on LG 16UT70Q.
	- Added new parameter for padding missing method arguments in ACPICA.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Pad missing method arguments in ACPICA` | `system.acpi_params.pad_missing_method_args` | [Default][True][False] | *Default* |

```
	- Fixed issue with Surface Pro 10 touch stops working after some time.
	- Changed the minimum value of the "Right button timeout" touchscreen setting to 200ms.
		- Smaller values are rejected in Setup and ignored by the touchscreen drivers.
		- Very low timeouts made dragging windows with the touchscreen unreliable and could stop the touchscreen, mouse and touchpad from responding.
	- Fixed issue where LAN connection did not come back after unplug and re-plug on Lenovo ThinkCentre M70q Gen6 (with Intel I219-LM Ethernet).
	- Fixed issue that brightness keys were not working on LG 16U70R-N.APC5U1.

- **Remote Management**

	- Fixed Custom Corporate Identity (CI) not being applied after upgrading from IGEL OS 11 to IGEL OS 12.
	- Improved stability when multiple commands are sent close to each other which modify device state.
	- Improved sending of the user login/logout events to the UMS.
	- Fixed incorrect UTC Unix epoch time calculation for BC&DR on Windows/IGEL OS dual-boot devices.
	- Fixed a possible crash while registering unknown apps in the UMS.
	- Fixed transferring of the system information to the UMS.
	- Fixed sporadic failure of automatic reconnecting to the UMS.
	- Fixed a rare case where the remote manager stopped responding during multiple file download failures. For slower downloads, consider increasing the `system.remotemanager.rmagent_timeout` registry setting.
	- Improved format validation of certificates added from UMS.
	- Fixed a rare case where a device lost its UMS registration together with all profile settings, although it had not been removed from the UMS.
		- A device now gives up its registration only after every configured UMS and ICG server has been asked, at least one of them has answered that the device is unknown, and that answer has been confirmed over a configurable period (24 hours by default).
		- Servers which are not reachable, and servers which refuse the device without stating that it is unknown, no longer influence that decision.
		- The new registry setting `system.remotemanager.release_delay` defines that period in seconds (default 86400, limited to 30 days).
		- If a device does give up its registration, it now documents the reason in a log file `/wfs/igel-rmagent/self-release-<timestamp>.log` for support analysis.
		- The device can now notify the user when a remote management problem is detected. The message asks the user to contact the IT helpdesk and names the unit ID of the device, so that the helpdesk can identify it. It appears when the device gives up its registration on its own, or when all configured servers have answered that the device is unknown. It is shown on the lock screen as well and stays until the user closes it. The user is informed only once per problem, not on every retry.
		- That message is switched off by default and is enabled by the new registry setting `system.remotemanager.notify_user_on_rm_problem`.
	- Improved Remote Management Agent graceful exit when the connection to UMS times out.
	- Fixed UMS autoregistration by triggering it for each network interface.
	- Fixed an issue where the remote management agent could take 90 seconds to stop during shutdown if a reconnect or post-connect task was in progress.
	- Fixed a rare crash of the Remote Management Agent that could occur shortly after booting the device, while it was connecting to the UMS. The agent was restarted automatically, so no user action was required. Until the restart had completed, the device could briefly appear as offline in the UMS, and the transfer of device information and the registration of installed apps could be delayed.
	- Fixed renewal of the root CA certificate used by the UMS or ICG server when the new certificate has the same distinguished name (DN) as the previous certificate.
	- Improved text and button consistency across the IGEL OS BC&DR dialogs.
	- Fixed requesting discovery data during the registration process. The discovery data is essential if the UMS is accessed over a reverse proxy or an application gateway.
	- Hardened locking mechanism while downloading files from UMS server.
	- Do not save wallpapers and bootsplash files in the WFS.
	- Fixed proxy fallback while connecting websocket to UMS or ICG.
	- Fixed transition of the rmagent's state from 'connecting' to 'connected' - now the 'connected' state isn't delayed by applying received configuration.
	- Fixed a possible premature reboot during on-boarding by Setup Assistant - reboot could be triggered inadvertently immediately after applying the received settings, before the apps installation is complete.
	- Fixed sporadic failure of reestablishing UMS connection after switch from WLAN to LAN.
	- Fixed older UMS profiles containing parameters that are no longer configurable preventing other profile settings from being applied correctly. Affected parameter values are now ignored with a warning, allowing the remaining settings to be applied.

- **Accessibility**

	- Fixed "Set DPI" not taking effect.
	- Fixed icons' scale in the system-tray for Microsoft Surface Pro 10 by setting Monitor DPI default to 150.
	- Removed password protection for accessibility features, including Screen Magnifier, Screen Reader, and On-Screen Keyboard.
	- Removed `Use screen magnifier` and `Use screen reader` parameters from Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- Improved the reliability of EFI partition operations to help maintain filesystem integrity during installation and update.
	- Improved command processing between IGEL Dual Boot and RMAgent and UMS by automatically handling UTF-8 BOM characters in exchanged messages.

- **Firmware Update**

	- Fixed the device getting stuck at the IGEL boot logo when using Emergency Boot.

- **IGEL Desktop**

	- Fixed missing zoom icon in Application Launcher.
	- Added a refresh button to the Display Tray application to recover displays that could sporadically appear black in multi-monitor setups.
	- Fixed wrong taskbar position when primary monitor is not the first monitor.
	- Fixed wrong state for auto-hidden taskbar.
	- Use `userinterface.regional_language.standards_formats` for translated weekdays in calendar.
	- Fixed black internal display when external monitor orientation is inverted.
	- Fixed long delay for desktop icons when starting up VDI environment
	- Fixed mixed colors in tray panel for certain theme and color combinations.
	- Fixed missing activation toggle after deactivating mobile broadband.
	- Fixed login window offset for specific taskbar configurations.
	- Fixed missing calendar week numbers in the calendar.
	- Fixed wrongly rendered tray icons.
	- Fixed wrong rotation of external displays on lid close.
	- Fixed incorrect auto-focus behavior for new windows appearing on the desktop such as the Zoom notification window.
	- Fixed broken Win+L hotkey to lock screen.
	- Fixed inhibiting screen saver while meetings are ongoing.
	- Fixed password field formatting when Kerberos extended login is enabled
	- Fixed broken display of tray icons.
	- Fixed bug not showing all tray icons from the same application.
	- Fixed broken display configurations when hot-plugging monitors.
	- Fixed the launch of some published Citrix applications.
	- Fixed wrong listing of applications in start menu when using guest user.
	- Fixed wrongly applied theme colors in generic-form dialogs.
	- Fixed the AD password change dialog freezing when using the window close button.
	- Fixed missing taskbar after registering device in UMS.
	- Fixed login dialog not appearing on devices when disclaimer is enabled.
	- Fixed wrong display ID in display tray app.
	- Fixed bug where original monitor positions were not respected when updating display layout.
	- Improved memory usage by reusing monitor identifier windows on display changes.
	- Fixed memory leak in tray applications.
	- Fixed Desktop and Start menu folders with a backslash () in their names not opening.
	- Fixed wrong monitor configuration when exceeding the frame buffer.
	- Fixed broken focus in Wifi credentials dialog.
	- Fixed remaining visual artifacts for remote Citrix applications.
	- Fixed wrong display of remote application icons.
	- Fixed hotkeys for window switching to behave as in IGEL OS 12.7.
	- Fixed black screen and crash after boot.
	- Improved texts for the brightness feature in the battery tray application.
	- Added possibility to reset the brightness value.
	- Fixed issue of hiding the brightness slider from the battery tray application when no value was set.
	- Fixed issue with black and mirrored displays on HP EliteDesk 7G1a with RX6300.
	- Fixed black screen shown on login screen.
	- Fixed monitor flickering after login.
	- Fixed scrolling issue in bluetooth, printer and wifi tray applications.
	- Fixed cropped wallpaper in login screen for multi-monitor setups.
	- Fixed wrong display layout after assigning a display profile.
	- Fixed an issue where an incorrect display resolution was applied when a different resolution was configured.
	- Fixed dead keys not producing correctly accented characters in the Start Menu search field when using German and Swiss keyboard layouts. Pressing a dead key followed by a letter, such as � + e, now produces the correctly accented character (�).
	- Fixed empty list of applications after switching tabs in start menu.
	- Fixed wrong navigation in start menu for sessions in nested folders.
	- Fixed window manager rendering issues when specific resolution and frequency combination are used on some monitors.
	- Fixed missing input events for device reported as "K-Tech Touch Pad KTP3 Mouse".
	- Added a dependency check preventing installation of IGEL Agent for Imprivata (IAFI) versions earlier than 1.7.3 on IGEL OS Base System 12.11 or higher.
	- Changed visibility of tooltips in taskbar to show immediately (was: one second delay).

- **Licensing**

	- Fixed UMS manageability problem in case an endpoint has a starter license and an Add-on license, but no Workspace Edition or IGEL Subscription license.

- **Mobile Broadband**

	- Fixed SIM PIN dialog not appearing automatically after boot.

- **TC Setup**

	- Fixed wrong theme colors for internal dialogs inside of Setup.

- **Virtualization**

	- Fixed inconsistent mouse scrolling when running IGEL OS as a VM in SINA Workstation.

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is managed, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.
- Due to the base system upgrade to Debian Trixie, IAFI versions 1.7.2 and earlier are no longer compatible with the new base system.
- Enabling or disabling device encryption may take longer on IGEL OS 12.11 than on earlier versions. The increase depends on the hardware used and may be more noticeable on slower devices.

- **OSC Installer**

	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- The network tray app does not display information about bonded network interfaces.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DisplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and power off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.
	- With certain monitors, switching from DP to HDMI on the Lenovo Neo 55q Gen 6 (Krackan Point) sometimes causes the system to reboot.
	- Multi-touch functionality not available for Blue Line Touch Monitor OP215.
	- The system can freeze when rotating a monitor in a multi-monitor configuration on HP EliteDesk 7 G1a devices.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	- Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	- Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.

- **BIOS**

	- On the Lenovo ThinkEdge SE50a Gen1, the ThinkLMI interface is not supported. This means getting/setting BIOS settings does not work. BIOS updates are supported.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-10-26 - [12.10.1](https://app.igel.com/app/base_system/12.10.1)

```
The new BUILD 12.10.1 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1787155887           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.35 #mainline-lxos12-g1792135217C      |
| Xorg X11 Server                           | 21.1.24-1igel1789626238          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.16-dfsg-1igel1789371158      |
| Virtualbox X11 Guest Utils                | 7.2.16-dfsg-1igel1789371158      |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```
Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.10.0

## New Features

- Added support for mapping Windows printer driver names for Citrix and RDP/AVD when adding printers via the Printer Tray app. The following existing parameters are used:
	- `app.cups_printing.print.cups.printer%.map_avd`
	- `app.cups_printing.print.cups.printer%.avd_printer_driver`
	- `app.cups_printing.print.cups.printer%.map_ica`
	- `app.cups_printing.print.cups.printer%.windows_driver.printerdriver`
- Added TPM-based device encryption support for HP EliteBook 6 G2a 14-inch and 16-inch Notebooks. Secure Boot must be enabled. (requires 12.10.0 PR1 and above; downgrades below 12.10.0 PR1 are not supported)
- Added registry options for configuring the userspace out-of-memory (OOM) killer.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Processes to exclude from OOM handling (dangerous)` | `system.memory.earlyoom.ignore_processes` | string | empty *Default* |
| `Available memory threshold for SIGTERM (%)` | `system.memory.earlyoom.mem_term_percent` | integer | 10 *Default* |
| `Available memory threshold for SIGKILL (%)` | `system.memory.earlyoom.mem_kill_percent` | integer | 5 *Default* |
| `Free swap threshold for SIGTERM (%)` | `system.memory.earlyoom.swap_term_percent` | integer | 10 *Default* |
| `Free swap threshold for SIGKILL (%)` | `system.memory.earlyoom.swap_kill_percent` | integer | 5 *Default* |
| `Process names that earlyoom avoids terminating` | `system.memory.earlyoom.avoid_processes` | string | empty *Default* |
| `Additional processes to terminate first` | `system.memory.earlyoom.prefer_processes` | string | empty *Default* |

```
- **UD Pocket**

	- Added support for UD Pocket Licensing (UDL) for devices with serial numbers starting from K086730001, including license expiration warnings.

- **Network**
	- Added the following parameter for network bond configuration:
```

| Parameter | Registry | Range | Value | Type |
| ------ | ------ | ------ | ------ | ------ |
| `Autoconnect retries` | `network.interfaces.bonding.bond%.autoconnect_retries` | [active][backup][all] | -1 *Default* | integer |
| `Fail-over MAC` | `network.interfaces.bonding.bond%.fail_over_mac` | [none] | *none* |  |
| `Primary reselect` | `network.interfaces.bonding.bond%.primary_reselect` | [active][follow] | *always* |  |
| `ARP validate` | `network.interfaces.bonding.bond%.arp_validate` | [always] | *none* |  |
| `Deliver traffic on inactive slaves` | `network.interfaces.bonding.bond%.all_slaves_active` | [better][failure] | enabled / *disabled* (default) | bool |
| `Bond options (fallback)` | `network.interfaces.bonding.bond%.bond_options` | [none] | empty *Default* | string |

```
	- Added kernel support for legacy iptables.

- **Setup Assistant**

	- Added NTP time server configuration during onboarding of a device.

- **Driver**

	- Updated displaylink userspace library libevdi.so to version 1.15

- **Evidian**

	- Added support for Evidian EAM Client app retrieving additional Kerberos ticket.
	- Added support for login with HID keyboard wedge readers and Evidian EAM Client application.
	- Added support for Evidian EAM Client username and password login.

- **Hardware**

	- Added hardware support for LENOVO ThinkCentre neo 55q Gen 6
	- Added hardware support for HP EliteBook 6 G2a 14 inch (AMD)
	- Added hardware support for HP EliteBook 6 G2a 16 inch (AMD)
	- Added hardware support for LENOVO ThinkEdge SE30n Gen2 Intel
	- Added hardware support for HP EliteBook 6 G2a 16 inch Notebook Thin Client
	- Added hardware support for LENOVO ThinkEdge SE10n Gen2
	- Added hardware support for HP EliteDesk 7 G1a.
	- Added hardware support for HP EliteBook 6 G2a 14 inch Notebook Thin Client
	- Added hardware support for LENOVO ThinkEdge SE60n Gen2
	- Added a registry option to perform full DisplayPort MST re-initialization after resume. This can resolve LG monitors remaining black in a DisplayPort daisy-chain configuration after a suspend/resume cycle. Set the registry key below to true to enable the workaround.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Perform full DP MST re-initialization at resume.` | `x.drivers.intel.dp_mst_teardown_quirk` | [Auto][True][False] | *Auto* |

```
	- Added hardware support for LENOVO ThinkEdge SE50a Gen1.
	- Added a parameter to configure the Intel DSP driver for the ClearCube CD7042.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Force the audio DSP driver. Use "Legacy HD-Audio" when the auto-detected driver fails to create a sound card.` | `system.sound_driver.snd_intel_dspcfg.dsp_driver` | [Default][Legacy HD-Audio][Intel SST][Intel SOF][Intel AVS] | *Default* |

```
	- Added support for detecting ClearCube CD7042/44 devices.
	- Changed the Intel audio DSP driver to "Legacy" on ClearCube CD7042/44 devices.

- **Remote Management**

	- Added remote management support for IMH-Scale, VM export and status commands

- **Dual Boot BC/DR (IGEL OS)**

	- Added automatic detection and boot of an IGEL UD Pocket connected via USB, without requiring manual configuration or user interaction. When a UD Pocket is connected, it boots automatically as part of the normal startup process. Otherwise, startup behavior remains unchanged.

- **IGEL Desktop**

	- Added the parameter `userinterface.system_tray.memory_mode` to control the memory usage of tray applications.
```

| Parameter | Registry | Type | Value | Tooltip |
| ------ | ------ | ------ | ------ | ------ |
| `Memory Mode` | `userinterface.system_tray.memory_mode` | string | performance *Default* / save memory | In the 'Save Memory' mode the system tray will consume less memory, but opening a system tray window will take slightly longer |

```
- **Mobile Broadband**

	- Added Quectel EM160R-GL Gen2, Quectel EM061K-GL and Quectel RM520N-GL WWAN support for Lenovo T14 Gen 5 series.
	- Added Quectel EM061K-GL and Quectel RM520N-GL WWAN support for Lenovo T14s Gen 5 Intel series.

## Security Fixes

- Fixed nss security issues CVE-2026-16389, CVE-2026-6772, CVE-2026-6767, CVE-2026-6766 and CVE-2026-12318.
- Fixed libcaca security issue CVE-2026-42046.
- Fixed curl security issues CVE-2026-7168, CVE-2026-5773, CVE-2026-3784, CVE-2026-3783, CVE-2025-14819, CVE-2025-14524 and CVE-2025-10148.
- Fixed giflib security issues CVE-2026-26740 and CVE-2026-23868.
- Fixed graphite2 security issue CVE-2026-50593.
- Fixed jq security issues CVE-2026-54679, CVE-2026-49839, CVE-2026-47770, CVE-2026-44777, CVE-2026-43896, CVE-2026-43895, CVE-2026-43894, CVE-2026-41257, CVE-2026-41256, CVE-2026-40164, CVE-2026-39979, CVE-2026-39956, CVE-2026-33948, CVE-2026-33947 and CVE-2026-32316.
- Fixed xz-utils security issue CVE-2026-34743.
- Fixed poppler security issues CVE-2025-52886, CVE-2025-50420, CVE-2025-43903 and CVE-2024-6239.
- Fixed protobuf security issues CVE-2026-6409, CVE-2026-0994, CVE-2025-4565 and CVE-2024-7254.
- Fixed python3.11 security issues CVE-2026-6100, CVE-2026-4519, CVE-2026-4224, CVE-2026-3644, CVE-2026-2297, CVE-2026-0672, CVE-2025-13462 and CVE-2023-52425.
- Fixed librabbitmq security issues CVE-2026-61547, CVE-2026-59986, CVE-2026-44236 and CVE-2026-44235.
- Fixed libxfont security issues CVE-2026-56003, CVE-2026-56002 and CVE-2026-56001.
- Fixed libxml2 security issues CVE-2026-1757, CVE-2026-0992, CVE-2026-0990, CVE-2026-0989, CVE-2025-8732 and CVE-2025-49794.
- Fixed rsync security issue CVE-2026-45232.
- Fixed python-urllib3 security issue CVE-2026-44431.
- Fixed python-xmltodict security issue CVE-2025-9375.
- Fixed sshfs-fuse security issues CVE-2026-48711 and CVE-2026-47187.
- Fixed spice-vdagent security issues CVE-2026-57966 and CVE-2026-57965.
- Fixed libarchive security issues CVE-2026-5745, CVE-2026-16517, CVE-2026-15028 and CVE-2026-14164.
- Fixed krb5 security issue CVE-2026-11850.
- Fixed libvncserver security issue CVE-2026-50538.
- Fixed openssh security issues CVE-2026-73283, CVE-2026-73282, CVE-2026-73281, CVE-2026-60002, CVE-2026-60001, CVE-2026-60000, CVE-2026-59999, CVE-2026-59998, CVE-2026-59997, CVE-2026-59996 and CVE-2026-59995.
- Fixed openvpn security issues CVE-2026-84732, CVE-2026-13698, CVE-2026-13122, CVE-2026-12996, CVE-2026-12932, CVE-2026-12117 and CVE-2026-11771.
- Fixed xorg-server security issues CVE-2026-56000 and CVE-2026-55999.
- Fixed aom security issues CVE-2026-56211, CVE-2026-56210, CVE-2026-56209, CVE-2026-56208, CVE-2024-5171 and CVE-2023-39616.
- Fixed bind9 security issues CVE-2026-13321, CVE-2026-13204, CVE-2026-12617, CVE-2026-11721, CVE-2026-11622, CVE-2026-11605, CVE-2026-11331, CVE-2026-10822 and CVE-2026-10723.
- Fixed gst-libav1.0 security issue CVE-2026-52717.
- Fixed gst-plugins-bad1.0 security issues CVE-2026-53701, CVE-2026-52719, CVE-2026-52718, CVE-2026-52722, CVE-2026-52720, CVE-2026-19387, CVE-2026-12892 and CVE-2026-12891.
- Updated ca-certificates to version 20260816.
- Fixed libgd2 security issue CVE-2026-9672.
- Fixed bluez security issues CVE-2026-80186, CVE-2026-80185 and CVE-2026-75032.
- Fixed libwebsockets security issue CVE-2026-78161.
- Fixed libass security issue CVE-2026-61627.
- Fixed expat security issues CVE-2026-76957, CVE-2026-72522, CVE-2026-56412, CVE-2026-56411, CVE-2026-56410, CVE-2026-56409, CVE-2026-56408, CVE-2026-56407, CVE-2026-56406, CVE-2026-56405, CVE-2026-56404, CVE-2026-56403, CVE-2026-56131 and CVE-2026-50219.
- Fixed libssh2 security issues CVE-2026-7598, CVE-2026-66034, CVE-2026-66032, CVE-2026-58051, CVE-2026-58050 and CVE-2025-15661.
- Changed the OpenSSH packages to the standard variant without GSS-API authentication and key exchange support. GSS-API support has been removed from the standard upstream packages to reduce the pre-authentication attack surface.
- Fixed gst-plugins-base1.0 security issue CVE-2026-18297.
- Fixed jbig2dec security issue CVE-2026-38076.
- Updated tzdata to version 2026c.
- Fixed openssl security issues CVE-2026-75803, CVE-2026-63076, CVE-2026-63074, CVE-2026-63072, CVE-2026-54874 and CVE-2026-42767.
- Backported kernel security fix for CVE-2026-53362.
- Updated GRUB to SBAT Level 6 to meet current Secure Boot requirements.
- Removed the compromised intermediate CA certificate emSign_ECC_Root_CA_-_G3.crt for security reasons.

## Resolved Issues

- Secure Kiosk App: Fixed popup windows breaking navigation history on websites which use POST requests.
- Secure Kiosk App: Fixed printing of multi-page PDFs by always enabling the print dialog.
- Fixed Cisco Jabber VDI audio output intermittently failing or stop working after the first call.
- CUPS printing app: Fixed the usage of printer queue names containing hyphens.
- Fixed the Device Encryption unlock dialog appearing only on the internal display. The dialog is now correctly shown on all connected displays, including external monitors.
- Fixed USB Access Control deny rules not correctly blocking USB storage devices or interface devices such as smart card readers.
- Fixed an issue where Custom Application scripts that start applications in the background could terminate prematurely.
- Fixed unnecessary memory usage by disabling fwupd.service by default, saving approximately 30 MiB of RAM.
- Fixed an issue where the Lid close actions were not executed when the laptop lid was closed.
- Fixed incorrect display of download progress notifications for custom partitions.
- Fixed missing notifications when a process had to be stopped due to low memory.
- Fixed detection of multi-GPU devices for display configuration quirks
- Fixed an issue where ssh.socket did not come up again after resume.

- **VMware Horizon**

	- Fixed Horizon windows not being placed on the correct monitor according to the startMonitor configuration.

- **App Management**

	- Fixed an issue where apps assigned via UMS could fail to download during initial startup if the connection to the UMS was not yet fully established.

- **Network**

	- Fixed proxy PAC file evaluation results not being applied correctly.
	- Fixed a possible race condition affecting proxy support setup during system startup.
	- Fixed a potential crash when searching for hidden Wi-Fi networks by SSID.
	- Fixed PPP compatibility with NetworkManager by reverting to version 2.4.9 with the latest security updates.
	- Updated libproxy to version 0.5.9, thus adding support for downloading PAC files via HTTPS
	- Fixed an issue where the LAN connection did not always come back up after resume.

- **WiFi**

	- Fixed Realtek WiFi driver rekey process causing short disconnects.

- **Open VPN**

	- Fixed VPN autostart issues when dealing with multiple network interfaces.

- **HID**

	- Fixed issue where the touchscreen was disabled after the Setup Assistant: Microsoft Surface devices can continue to be operated without requiring an external mouse.
	- Fixed mouse cursor disappearing in sessions when a connected touchscreen is powered off or disconnected.

- **Setup Assistant**

	- Fixed the network interface name displayed in the `Setup Assistant  System Information` dialog to always match the interface configured in the Setup Assistant, which is the first network interface.
	- Fixed handling of multiple Ethernet devices in the Setup Assistant during first boot.

- **Driver**

	- Fixed driver selection for dual-GPU systems by adding a registry key to switch between the amdgpu and modesetting drivers, with modesetting remaining the default.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Use generic modesetting driver for AMDGPU in Dual GPU cases.` | `x.drivers.amdgpu.use_modesetting_for_dual_gpu` | bool | *enabled* (default) / disabled |

```
- **VirtualBox**

	- Fixed a mouse position offset which occurred after adding or removing a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed visual distortions which occurred when adding a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed driver selection for the VMGFX DRM driver by adding a registry option to use modesetting, enabled by default on SINA Workstation virtual machines
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Use generic modesetting driver for VMWare virtual graphics.` | `x.drivers.vmware.use_modesetting` | [Auto][True][False] | *Auto* |

```
- **Audio**

	- Fixed incorrect test sound playback for mono audio output in audio tray app, where "Front Left" was played instead of "Front Center".
	- Fixed incorrect default audio output selection for DisplayPort and HDMI monitors on Amulet Hotkey DX1715 devices.
	- Fixed internal microphone not being detected on HP 255 G10 notebooks.
	- Fixed incomplete or unintended test sound playback when switching between audio output devices in the audio tray app.
	- Fixed audio debug messages appearing during normal operation.

- **Hardware**

	- Fixed display resolution limitations on certain monitors by adding an option to ignore the stereo mode flag in the monitor EDID.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Ignore stereo mode flag in EDID` | `x.drivers.kms.ignore_stereo_mode` | [Default][Enabled][Disabled] | *Default* |

```
	- Fixed issue where the system and taskbar remained unresponsive for up to 90 seconds after the first resume following a reboot.
	- Improved the robustness of the license check in case of USB enumeration errors of external LAN devices.
	- HP T740 / T755 six display setup: Fixed a memory leak which happened during display reconfiguration or display hotplug.
	- Fixed an issue where Wake-on-LAN did not work from suspend on Lenovo Neo 55q Gen 6 (Krackan Point).
	- Fixed issue with Surface Pro 10 touch stops working after some time.

- **Remote Management**

	- Improved stability when multiple commands are sent close to each other which modify device state.
	- Fixed an issue that could cause app installations and updates to fail after a network change, such as connecting to a VPN.
	- Fixed incorrect UTC Unix epoch time calculation for BC&DR on Windows/IGEL OS dual-boot devices.
	- Fixed transferring of the system information to the UMS.
	- Fixed recognizing of the public CA during device registration in the Setup Assistant, in cases where CA changes.
	- Fixed sporadic failure of automatic reconnecting to the UMS.
	- Fixed a rare case where the remote manager stopped responding during multiple file download failures. For slower downloads, consider increasing the `system.remotemanager.rmagent_timeout` registry setting.
	- Reduced memory consumption of the pullfile command
	- Fixed a rare case where a device lost its UMS registration together with all profile settings, although it had not been removed from the UMS.
		- A device now gives up its registration only after every configured UMS and ICG server has been asked, at least one of them has answered that the device is unknown, and that answer has been confirmed over a configurable period (24 hours by default).
		- Servers which are not reachable, and servers which refuse the device without stating that it is unknown, no longer influence that decision.
		- The new registry setting `system.remotemanager.release_delay` defines that period in seconds (default 86400, limited to 30 days).
		- If a device does give up its registration, it now documents the reason in a log file `/wfs/igel-rmagent/self-release-<timestamp>.log` for support analysis.
		- The device can now notify the user when a remote management problem is detected. The message asks the user to contact the IT helpdesk and names the unit ID of the device, so that the helpdesk can identify it. It appears when the device gives up its registration on its own, or when all configured servers have answered that the device is unknown. It is shown on the lock screen as well and stays until the user closes it. The user is informed only once per problem, not on every retry.
		- That message is switched off by default and is enabled by the new registry setting `system.remotemanager.notify_user_on_rm_problem`.
	- Improved Remote Management Agent graceful exit when the connection to UMS times out.
	- Fixed UMS autoregistration by triggering it for each network interface.
	- Fixed a rare crash of the Remote Management Agent that could occur shortly after booting the device, while it was connecting to the UMS. The agent was restarted automatically, so no user action was required. Until the restart had completed, the device could briefly appear as offline in the UMS, and the transfer of device information and the registration of installed apps could be delayed.
	- Fixed renewal of the root CA certificate used by the UMS or ICG server when the new certificate has the same distinguished name (DN) as the previous certificate.
	- Fixed requesting discovery data during the registration process. The discovery data is essential if the UMS is accessed over a reverse proxy or an application gateway.

- **Accessibility**

	- Fixed icons' scale in the system-tray for Microsoft Surface Pro 10 by setting Monitor DPI default to 150.
	- Removed password protection for accessibility features, including Screen Magnifier, Screen Reader, and On-Screen Keyboard.
	- Removed `Use screen magnifier` and `Use screen reader` parameters from Setup.

- **IGEL Desktop**

	- Fixed missing zoom icon in Application Launcher.
	- Added a refresh button to the Display Tray application to recover displays that could sporadically appear black in multi-monitor setups.
	- Fixed wrong taskbar position when primary monitor is not the first monitor.
	- Fixed mixed colors in tray panel for certain theme and color combinations.
	- Fixed missing activation toggle after deactivating mobile broadband.
	- Fixed missing calendar week numbers in the calendar.
	- Fixed wrong rotation of external displays on lid close.
	- Fixed incorrect auto-focus behavior for new windows appearing on the desktop such as the Zoom notification window.
	- Fixed broken Win+L hotkey to lock screen.
	- Fixed inhibiting screen saver while meetings are ongoing.
	- Added a configuration parameter to select the first day of the week shown in the calendar.
```

| Parameter | Registry | Type | Range | Value |
| ------ | ------ | ------ | ------ | ------ |
| First day of the week | userinterface.calendar.first_day_of_week | string | [monday][sunday] | monday (default) |

```
		- The parameter can be changed in Time and Date tray application.
	- Fixed broken display of tray icons.
	- Fixed bug not showing all tray icons from the same application.
	- Fixed broken display configurations when hot-plugging monitors.
	- Fixed the launch of some published Citrix applications.
	- Fixed wrong listing of applications in start menu when using guest user.
	- Fixed black screens with only the mouse cursor visible after rebooting a system with a six-monitor 4K configuration using internal and external GPUs.
	- Fixed missing taskbar after registering device in UMS.
	- Fixed wrong display ID in display tray app.
	- Fixed bug where original monitor positions were not respected when updating display layout.
	- Improved memory usage by reusing monitor identifier windows on display changes.
	- Fixed memory leak in tray applications.
	- Fixed Desktop and Start menu folders with a backslash () in their names not opening.
	- Fixed wrong monitor configuration when exceeding the frame buffer.
	- Fixed broken focus in Wifi credentials dialog.
	- Fixed black screen shown on login screen.
	- Fixed monitor flickering after login.
	- Fixed wrong display layout after assigning a display profile.
	- Fixed an issue where an incorrect display resolution was applied when a different resolution was configured.
	- Fixed the AD password change dialog freezing when using the window close button.

- **Licensing**

	- Fixed UMS manageability problem in case an endpoint has a starter license and an Add-on license, but no Workspace Edition or IGEL Subscription license.

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is managed, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- The network tray app does not display information about bonded network interfaces.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **Smartcard**

	- Smart card logon in IGEL for Windows sessions fails with error "No certificate detected"

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DisplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.
	- With certain monitors, switching from DP to HDMI on the Lenovo Neo 55q Gen 6 (Krackan Point) sometimes causes the system to reboot.
	- Multi-touch functionality not available for Blue Line Touch Monitor OP215.
	- The system can freeze when rotating a monitor in a multi-monitor configuration on HP EliteDesk 7 G1a devices.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	- Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	- Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.
	- The automatic Braille display detection system sometimes picks up non-Braille-display devices, rendering them unusable. A workaround is to disable the Braille support: `User Interface > Accessibility > Screen Reader > Braille > Enable Braille support > Disable`.

- **BIOS**

	- On the Lenovo ThinkEdge SE50a Gen1, the ThinkLMI interface is not supported. This means getting/setting BIOS settings does not work. BIOS updates are supported.
- **Dual Boot BC/DR (IGEL OS)**
	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-10-26 - [12.8.4 PR2](https://app.igel.com/app/base_system/12.8.4+2)

```
The new BUILD 12.8.4 PR2 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1788426253C     |
| Xorg X11 Server                           | 21.1.24-1igel1786006832          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.16-dfsg-1igel1789371158      |
| Virtualbox X11 Guest Utils                | 7.2.16-dfsg-1igel1789371158      |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```
Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.4 LTS

## Security Fixes

- Updated GRUB to SBAT Level 6 to meet current Secure Boot requirements.

## Resolved Issues

- **Remote Management**

	- Fixed renewal of the root CA certificate used by the UMS or ICG server when the new certificate has the same distinguished name (DN) as the previous certificate.

- **IGEL Desktop**

	- Fixed black screen shown on login screen.
	- Fixed monitor flickering after login.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is managed, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DisplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-10-23 - [12.10.0 PR3](https://app.igel.com/app/base_system/12.10.0+3)

```
The new BUILD 12.10.0 PR3 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1787155887           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.35 #mainline-lxos12-g1788426662C      |
| Xorg X11 Server                           | 21.1.23-1igel1780396689          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.10.0 PR 2

## Security Fixes

- Updated GRUB to SBAT Level 6 to meet current Secure Boot requirements.

## Resolved Issues

- **Audio**

	- Fixed missing audio tray icon and audio devices when the PipeWire backend was enabled.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.
- On laptops with the lid closed, the Device Encryption unlock dialog is displayed on the closed internal display and is not shown on external monitors connected through a docking station.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **Smartcard**

	- Smart card logon in IGEL for Windows sessions fails with error "No certificate detected"

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	- Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	- Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.
	- The automatic Braille display detection system sometimes picks up non-Braille-display devices, rendering them unusable. A workaround is to disable the Braille support: `User Interface > Accessibility > Screen Reader > Braille > Enable Braille support > Disable`.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-10-12 - [12.10.0 PR2](https://app.igel.com/app/base_system/12.10.0+2)

```
The new BUILD 12.10.0 PR2 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1787155887           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037 |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.35 #mainline-lxos12-g1788426662C |
| Xorg X11 Server                           | 21.1.23-1igel1780396689          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.10.0 PR 1

## Resolved Issues

- Fixed Cisco Jabber VDI audio output intermittently fail or stop working after the first call.
- Updated GRUB to SBAT Level 5 to meet current Secure Boot requirements.

- **WiFi**

	- Fixed Realtek WiFi driver rekey process causing short disconnects.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.
- On laptops with the lid closed, the Device Encryption unlock dialog is displayed on the closed internal display and is not shown on external monitors connected through a docking station.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **Smartcard**

	- Smart card logon in IGEL for Windows sessions fails with error "No certificate detected"

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	- Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	- Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.
	- The automatic Braille display detection system sometimes picks up non-Braille-display devices, rendering them unusable. A workaround is to disable the Braille support: `User Interface > Accessibility > Screen Reader > Braille > Enable Braille support > Disable`.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-09-29 - [12.8.4](https://app.igel.com/app/base_system/12.8.4)

```
The new BUILD 12.8.4 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1788426253C     |
| Xorg X11 Server                           | 21.1.24-1igel1786006832          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.16-dfsg-1igel1789371158      |
| Virtualbox X11 Guest Utils                | 7.2.16-dfsg-1igel1789371158      |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.3 LTS

## New Features

- Added a registry option to perform full DisplayPort MST re-initialization after resume. This can resolve LG monitors remaining black in a DisplayPort daisy-chain configuration after a suspend/resume cycle. Set the registry key below to true to enable the workaround.
- Added registry key to enable DP MST re-initialization at resume quirk over IGEL registry setting.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Perform full DP MST re-initialization at resume.` | `x.drivers.intel.dp_mst_teardown_quirk` | [Auto][True][False] | *Auto* |

```
- Added registry options for configuring the userspace out-of-memory (OOM) killer.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Processes to exclude from OOM handling (dangerous)` | `system.memory.earlyoom.ignore_processes` | string | empty *Default* |
| `Available memory threshold for SIGTERM (%)` | `system.memory.earlyoom.mem_term_percent` | integer | 10 *Default* |
| `Available memory threshold for SIGKILL (%)` | `system.memory.earlyoom.mem_kill_percent` | integer | 5 *Default* |
| `Free swap threshold for SIGTERM (%)` | `system.memory.earlyoom.swap_term_percent` | integer | 10 *Default* |
| `Free swap threshold for SIGKILL (%)` | `system.memory.earlyoom.swap_kill_percent` | integer | 5 *Default* |
| `Process names that earlyoom avoids terminating` | `system.memory.earlyoom.avoid_processes` | string | empty *Default* |
| `Additional processes to terminate first` | `system.memory.earlyoom.prefer_processes` | string | empty *Default* |

```
- **Smartcard**

	- Added option "No action" to Smartcard removal action parameter. When selected, no action is performed when the smart card is removed.
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security>Logon>Active Directory/Kerberos | Smartcard removal action | auth.login.sc_removal_action | log out(default)/lock device/no action |

```
- **Hardware**

	- Added support for detecting ClearCube CD7042/44 devices.
	- Switched to the "Legacy" Intel audio DSP driver on ClearCube CD7042/44 devices.

- **Remote Management**

	- Restricted execution of the rmagent-pull-appauthtoken command to privileged users: The command is now refused when invoked by a non-privileged user.

## Security Fixes

- Backported kernel security fix for CVE-2026-53362.
- Fixed nss security issue CVE-2026-16389.
- Fixed bind9 security issues CVE-2026-13321, CVE-2026-13204, CVE-2026-12617, CVE-2026-11721, CVE-2026-11622, CVE-2026-11605, CVE-2026-11331, CVE-2026-10822 and CVE-2026-10723.
- Fixed aom security issues CVE-2026-56211, CVE-2026-56210, CVE-2026-56209 and CVE-2026-56208.
- Fixed libass security issue CVE-2026-61627.
- Fixed expat security issues CVE-2026-76957, CVE-2026-72522, CVE-2026-56412, CVE-2026-56411, CVE-2026-56410, CVE-2026-56409, CVE-2026-56408, CVE-2026-56407, CVE-2026-56406, CVE-2026-56405, CVE-2026-56404, CVE-2026-56403, CVE-2026-56131 and CVE-2026-50219.
- Fixed poppler security issues CVE-2025-52886, CVE-2025-50420, CVE-2025-43903 and CVE-2024-6239.
- Fixed librabbitmq security issues CVE-2026-61547 and CVE-2026-59986.
- Fixed libssh2 security issues CVE-2026-7598, CVE-2026-66034, CVE-2026-66032, CVE-2026-58051, CVE-2026-58050 and CVE-2025-15661.
- Fixed bluez security issues CVE-2026-80186, CVE-2026-80185 and CVE-2026-75032.
- Fixed libarchive security issues CVE-2026-16517 and CVE-2026-15028.
- Fixed libgd2 security issue CVE-2026-9672.
- Fixed libwebsockets security issue CVE-2026-78161.
- Fixed openssh security issues CVE-2026-73283, CVE-2026-73282 and CVE-2026-73281.
- Changed the OpenSSH packages to the standard variant without GSS-API authentication and key exchange support. GSS-API support has been removed from the standard upstream packages to reduce the pre-authentication attack surface.
- Fixed openvpn security issue CVE-2026-84732.
- Fixed xorg-server security issues CVE-2026-56000 and CVE-2026-55999.
- Fixed gst-plugins-base1.0 security issue CVE-2026-18297.

## Resolved Issues

- CUPS printing app: Fixed the usage of printer queue names containing hyphens.
- No longer run the fwupd.service by default. This change saves approx. 30MiB of RAM.
- Fixed incorrect display of download progress notifications for custom partitions.
- Fixed missing notifications when a process had to be stopped due to low memory.
- Updated GRUB to SBAT Level 5 to meet current Secure Boot requirements.

- **Setup Assistant**

	- Fixed the network interface name displayed in the `Setup Assistant  System Information` dialog to always match the interface configured in the Setup Assistant, which is the first network interface.
	- During first boot, the Setup Assistant can now handle multiple Ethernet devices.

- **VirtualBox**

	- Fixed a mouse position offset which occured after adding or removing a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed visual distortions which occurred when adding a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Added a registry option to use modesetting for the VMGFX DRM driver, which is enabled by default when IGEL OS is running as a virtual machine on a SINA Workstation.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Use generic modesetting driver for VMWare virtual graphics.` | `x.drivers.vmware.use_modesetting` | [Auto][True][False] | *Auto* |

```
- **Remote Management**

	- Fixed recognizing of the public CA while device registering in the Setup Assistant, in cases where CA changes.
	- Fixed a rare case where the remote manager stopped responding during multiple file download failures. For slower downloads, consider increasing the `system.remotemanager.rmagent_timeout` registry setting.
	- Fixed a rare case where a device lost its UMS registration together with all profile settings, although it had not been removed from the UMS.
		- A device now gives up its registration only after every configured UMS and ICG server has been asked, at least one of them has answered that the device is unknown, and that answer has been confirmed over a configurable period (24 hours by default).
		- Servers which are not reachable, and servers which refuse the device without stating that it is unknown, no longer influence that decision.
		- The new registry setting `system.remotemanager.release_delay` defines that period in seconds (default 86400, limited to 30 days).
		- If a device does give up its registration, it now documents the reason in a log file `/wfs/igel-rmagent/self-release-<timestamp>.log` for support analysis.
		- The device can now notify the user when a remote management problem is detected. The message asks the user to contact the IT helpdesk and names the unit ID of the device, so that the helpdesk can identify it. It appears when the device gives up its registration on its own, or when all configured servers have answered that the device is unknown. It is shown on the lock screen as well and stays until the user closes it. The user is informed only once per problem, not on every retry.
		- That message is switched off by default and is enabled by the new registry setting `system.remotemanager.notify_user_on_rm_problem`.
	- Fixed UMS autoregistration by triggering it for each network interface.
	- Fixed a rare crash of the remote management agent (igel-rmagent) that could occur shortly after booting the device, while it was connecting to the UMS. The agent was restarted automatically, so no user action was required. Until the restart had completed, the device could briefly appear as offline in the UMS, and the transfer of device information and the registration of installed apps could be delayed.

- **Accessibility**

	- Removed password protection for accessibility features, including Screen Magnifier, Screen Reader, and On-Screen Keyboard.
	- Removed `Use screen magnifier` and `Use screen reader` parameters from Setup.

- **IGEL Desktop**

	- Fixed missing calendar week numbers in the calendar.
	- Fixed incorrect auto-focus behavior for new windows appearing on the desktop like the Zoom notification window.
	- Fixed broken Win+L hotkey to lock screen.
	- Added a configuration parameter to select the first day of the week shown in the calendar.
```

| Parameter | Registry | Type | Range | Value |
| ------ | ------ | ------ | ------ | ------ |
| First day of the week | userinterface.calendar.first_day_of_week | string | [monday][sunday] | monday (default) |

```
		- The parameter can be changed in Time and Date tray application.
	- Fixed the AD password change dialog freezing when using the window close button.
	- Fixed missing taskbar after registering device in UMS.
	- Fixed bug where original monitor positions were not respected when updating display layout.
	- Fixed memory leak in tray applications.

- **TC Setup**

	- Fixed bug where space could not be entered into password field of TC-Setup login dialog.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		- Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	- Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	- If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	- The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-09-01 - [12.10.0 PR1](https://app.igel.com/app/base_system/12.10.0+1)

```
The new BUILD 12.10.0 PR1 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------
| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1787155887           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.35 #mainline-lxos12-g1781001272     |
| Xorg X11 Server                           | 21.1.23-1igel1780396689          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.10.0

## New Features

- Added support for mapping Windows printer driver names for Citrix and RDP/AVD when adding printers via the Printer Tray app. The following existing parameters are used:

	 - `app.cups_printing.print.cups.printer%.map_avd`
	 - `app.cups_printing.print.cups.printer%.avd_printer_driver`
	 - `app.cups_printing.print.cups.printer%.map_ica`
	 - `app.cups_printing.print.cups.printer%.windows_driver.printerdriver`

- Added TPM-based device encryption support for HP EliteBook 6 G2a 14-inch and 16-inch Notebooks. Secure Boot must be enabled. (requires 12.10.0 PR1 and above; downgrades below 12.10.0 PR1 are not supported)

- **Driver**

	- Updated displaylink userspace library libevdi.so to version 1.15

- **Hardware**

	- Added hardware support for LENOVO ThinkCentre neo 55q Gen 6
	- Added hardware support for HP EliteBook 6 G2a 14 inch (AMD)
	- Added hardware support for HP EliteBook 6 G2a 16 inch (AMD)
	- Added hardware support for HP EliteBook 6 G2a 16 inch Notebook Thin Client
	- Added hardware support for HP EliteBook 6 G2a 14 inch Notebook Thin Client
	- Added a parameter to configure the Intel DSP driver for the ClearCube CD7042.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Force the audio DSP driver. Use "Legacy HD-Audio" when the auto-detected driver fails to create a sound card.`  |  `system.sound_driver.snd_intel_dspcfg.dsp_driver`  |  [Default][Legacy HD-Audio][Intel SST][Intel SOF][Intel AVS]  |  *Default*  |

```
## Resolved Issues

- Secure Kiosk App: Fixed popup windows breaking navigation history on websites which use POST requests.
- Secure Kiosk App: Fixed printing of multi-page PDFs by always enabling the print dialog.
- CUPS printing app: Fixed the usage of printer queue names containing hyphens.
- Fixed black monitors exceeding the maximum frame buffer.

- **VMware Horizon**

	- Fixed Horizon windows not being placed on the correct monitor according to the startMonitor configuration.

- **Network**

	- Fixed PAC file evaluation results not being applied correctly.
	- Fixed a possible race condition affecting proxy support setup during system startup.

- **Remote Management**

	- Improved stability when multiple commands are sent close to each other which modify device state.
	- Fixed an issue that could cause app installations and updates to fail after a network change, such as connecting to a VPN.
	- Fixed transferring of the system information to the UMS.
	- Fixed recognizing of the public CA while device registering in the Setup Assistant, in cases where CA changes.
	- Fixed a rare case where the remote manager stopped responding during multiple file download failures.
	- For slower downloads, consider increasing the `system.remotemanager.rmagent_timeout` registry setting.

- **Accessibility**

	- Fixed icons' scale in the system-tray for Microsoft Surface Pro 10 by setting Monitor DPI default to 150.

- **IGEL Desktop**

	- Added a refresh button to the Display Tray application to recover displays that could sporadically appear black in multi-monitor setups.
	- Fixed wrong taskbar position when primary monitor is not the first monitor.
	- Fixed mixed colors in tray panel for certain theme and color combinations.
	- Fixed broken display of tray icons.
	- Fixed login dialog not appearing on devices when disclaimer is enabled.
	- Fixed wrong display ID.
	- Fixed wrong monitor configuration when exceeding frame buffer.
	- Fixed broken focus in Wifi credentials dialog.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.
- On laptops with the lid closed, the Device Encryption unlock dialog is displayed on the closed internal display and is not shown on external monitors connected through a docking station.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **Smartcard**

	- Smart card logon in IGEL for Windows sessions fails with error "No certificate detected"

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	    - Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	    - Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-08-21 - [12.8.3](https://app.igel.com/app/base_system/12.8.3)

```
The new BUILD 12.8.3 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1785933202C     |
| Xorg X11 Server                           | 21.1.23-1igel1780396689          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.2 LTS

## New Features

- **WiFi**

	- Added a parameter for showing only managed wireless networks in the wifi tray app.
	When enabled, the user cannot connect to unmanaged SSIDs.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Show only managed wireless networks` | `network.interfaces.wirelesslan.device0.show_only_managed_ssids` | bool | enabled / *disabled* (default) |

```
- **Smartcard**

	- Added a parameter to enable or disable support for the Kerberos smart card PKINIT PAChecksum2 extension. This parameter must be enabled when using Windows Server 2025 or later.
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| Send PAChecksum2 in PKINIT | auth.krb5.realms.pkinit.pkinit_send_pachecksum2 | true(default)/false |

```
- **Hardware**

	- Added a parameter to configure the Intel DSP driver on the ClearCube CD7042.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Force the audio DSP driver. Use "Legacy HD-Audio" when the auto-detected driver fails to create a sound card.`  |  `system.sound_driver.snd_intel_dspcfg.dsp_driver`  |  [Default][Legacy HD-Audio][Intel SST][Intel SOF][Intel AVS]  |  *Default*  |

```
- **Dual Boot BC/DR (IGEL OS)**

	- Enhanced Boot Menu Design for BC&DR
	- Improved GRUB reliability and operational behavior.

## Security Fixes

- Fixed krb5 security issue CVE-2026-11850.
- Fixed libvncserver security issues CVE-2026-50538 and CVE-2026-44988.
- Fixed libwebsockets security issue CVE-2026-10650.
- Fixed opensc security issue CVE-2026-10275.
- Fixed xorg-server security issues CVE-2026-50256, CVE-2026-50257, CVE-2026-50258, CVE-2026-50259, CVE-2026-50260, CVE-2026-50261, CVE-2026-50262 and CVE-2026-50263.
- Fixed bind9 security issues CVE-2026-5950, CVE-2026-5946, CVE-2026-3592 and CVE-2026-3039.
- Fixed gvfs security issues CVE-2026-28296 and CVE-2026-28295.
- Fixed glibc security issues CVE-2026-4438, CVE-2026-4437, CVE-2026-4046, CVE-2026-0915, CVE-2026-0861 and CVE-2025-15281.
- Fixed libcap2 security issue CVE-2026-4878.
- Fixed libexif security issues CVE-2026-40386, CVE-2026-40385 and CVE-2026-32775.
- Fixed libgcrypt20 security issue CVE-2026-41989.
- Fixed haveged security issue CVE-2026-41054.
- Fixed samba security issues CVE-2026-2340, CVE-2026-3012, CVE-2026-3238, CVE-2026-4480 and CVE-2026-4408.
- Fixed openjpeg2 security issue CVE-2026-6192.
- Fixed poppler security issues CVE-2026-10118, CVE-2025-52885 and CVE-2025-43718.
- Fixed python3.11 security issues CVE-2026-6100, CVE-2026-4519, CVE-2026-4224, CVE-2026-3644, CVE-2026-2297, CVE-2026-0672, CVE-2025-13462, CVE-2023-52425, CVE-2026-1299, CVE-2026-0865, CVE-2026-0672, CVE-2025-8291, CVE-2025-8194, CVE-2025-6075, CVE-2025-6069, CVE-2025-4516, CVE-2025-15282, CVE-2025-13837, CVE-2025-13836, CVE-2025-12084 and CVE-2025-11468.
- Fixed openssl security issues CVE-2026-9076, CVE-2026-7383, CVE-2026-45447, CVE-2026-45446, CVE-2026-45445, CVE-2026-42770, CVE-2026-42766, CVE-2026-34182 and CVE-2026-34180.
- Fixed taglib security issue CVE-2023-47466.
- Fixed rsync security issues CVE-2026-45232, CVE-2026-43620, CVE-2026-43619, CVE-2026-43618, CVE-2026-43617 and CVE-2026-29518.
- Fixed sed security issue CVE-2026-5958.
- Fixed openssl1.1 security issues CVE-2026-28390, CVE-2026-28389, CVE-2026-28388, CVE-2026-28387, CVE-2026-22796, CVE-2026-22795, CVE-2025-9230, CVE-2025-69421, CVE-2025-69420, CVE-2025-69419, CVE-2025-69418, CVE-2025-68160, CVE-2024-9143, CVE-2024-5535, CVE-2024-4741, CVE-2024-2511, CVE-2024-13176, CVE-2024-0727, CVE-2023-5678, CVE-2023-3817, CVE-2023-3446, CVE-2023-2650, CVE-2023-0466, CVE-2023-0465, CVE-2023-0464, CVE-2023-0286, CVE-2023-0215, CVE-2022-4450, CVE-2022-4304, CVE-2022-2097, CVE-2022-2068, CVE-2022-1292, CVE-2022-0778, CVE-2021-4160, CVE-2021-3712, CVE-2021-3711, CVE-2021-3450, CVE-2021-3449, CVE-2021-23841, CVE-2021-23840, CVE-2020-1971 and CVE-2020-1967.
- Updated ca-certificates package to version 20260601.
- Fixed openvpn security issues CVE-2026-13698, CVE-2026-13122, CVE-2026-12996, CVE-2026-12932, CVE-2026-12117 and CVE-2026-11771.
- Updated wireless-regdb package to version 2026.05.30.
- Fixed jq security issues CVE-2026-54679, CVE-2026-49839, CVE-2026-47770, CVE-2026-44777, CVE-2026-43896, CVE-2026-43895, CVE-2026-43894, CVE-2026-41257, CVE-2026-41256, CVE-2026-40164, CVE-2026-39979, CVE-2026-39956, CVE-2026-33948, CVE-2026-33947 and CVE-2026-32316.
- Fixed librabbitmq security issues CVE-2026-44236 and CVE-2026-44235.
- Fixed python-urllib3 security issue CVE-2026-44431.
- Fixed gst-libav1.0 security issue CVE-2026-52717.
- Fixed gst-plugins-bad1.0 security issues CVE-2026-53701, CVE-2026-52719 and CVE-2026-52718.
- Fixed gst-plugins-good1.0 security issues CVE-2026-5056, CVE-2026-46470, CVE-2026-46469, CVE-2026-39044, CVE-2026-39043 and CVE-2026-1940.
- Fixed libarchive security issues CVE-2026-5745 and CVE-2026-14164.
- Fixed nss security issues CVE-2026-6772, CVE-2026-6767, CVE-2026-6766 and CVE-2026-12318.
- Fixed libcaca security issue CVE-2026-42046.
- Fixed curl security issues CVE-2026-7168, CVE-2026-5773, CVE-2026-3784, CVE-2026-3783, CVE-2025-14819, CVE-2025-14524 and CVE-2025-10148.
- Fixed giflib security issues CVE-2026-26740 and CVE-2026-23868.
- Fixed graphite2 security issue CVE-2026-50593.
- Fixed xz-utils security issue CVE-2026-34743.
- Fixed protobuf security issues CVE-2026-6409, CVE-2026-0994, CVE-2025-4565 and CVE-2024-7254.
- Fixed libxfont security issues CVE-2026-56003, CVE-2026-56002 and CVE-2026-56001.
- Fixed libxml2 security issues CVE-2026-1757, CVE-2026-0992, CVE-2026-0990, CVE-2026-0989, CVE-2025-8732 and CVE-2025-49794.
- Fixed python-xmltodict security issue CVE-2025-9375.
- Fixed sshfs-fuse security issues CVE-2026-48711 and CVE-2026-47187.
- Fixed openssh security issues CVE-2026-60002, CVE-2026-60001, CVE-2026-60000, CVE-2026-59999, CVE-2026-59998, CVE-2026-59997, CVE-2026-59996 and CVE-2026-59995.
- Fixed spice-vdagent security issues CVE-2026-57966 and CVE-2026-57965.

## Resolved Issues

- Added a refresh button to the Display Tray application to recover displays that could sporadically appear black in multi-monitor setups.
- Fixed autostart notification of sessions in case session restart is active.
- Fixed the user session not being properly closed when the system was suspended with no login method configured.
- Fixed Hyper-V guest OS capabilities (Hyper-V is not officially supported).
- Fixed USB Access Control deny rules not correctly blocking USB storage devices or interface devices such as smart card readers.
- Fixed login mask not appearing on Dell devices when disclaimer is enabled.

- **VMware Horizon**

	- Fixed Horizon windows not being placed on the correct monitor according to the startMonitor configuration.

- **App Management**

	- Fixed IGEL App deployment when `Action after app assignment from UMS` was set to `Nothing` and devices were moved between directories in UMS with different IGEL App assignments.

- **Network**

	- Fixed PAC file evaluation results not being applied correctly.
	- Fixed a potential crash when searching for hidden Wi-Fi networks by SSID.
	- Fixed PPP compatibility with NetworkManager by reverting to version 2.4.9 with the latest security updates.

- **Smartcard**

	- Fixed Active Directory/Kerberos logon with smartcard to Windows Server 2025 based Active Directory domains by implementing PKINIT PAChecksum2 extension. Added a parameter to switch support of the extension:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| Send PAChecksum2 in PKINIT | auth.krb5.realms.pkinit.pkinit_send_pachecksum2 | true(default)/false |

```
- **HID**

	- Fixed issue with HP SmartCard keyboards which needed an extra key press to wake up at boot. Affected models:
	    - TPC-C001K
	    - SK-2027

- **Audio**

	- Fixed internal microphone not found issue with HP 255 G10 laptop.

- **Hardware**

	- Fixed issue where the system and taskbar remained unresponsive for up to 90 seconds after the first resume following a reboot.
	- Fixed touchpad support for the Lenovo T14 Gen 6 with Intel Lunar Lake CPU.
	- Fixed flickering of full-HD webcam (Logitech HD Pro Webcam C920)

- **Remote Management**

	- Fixed log collection via UMS hanging for an extended period if X11 or a user systemd session was no longer available.
	- Fixed Custom Corporate Identity (CI) not being applied after upgrading from IGEL OS 11 to IGEL OS 12.
	- Improved stability when multiple commands are sent close to each other which modify device state.
	- Fixed a bug where the system failed to prompt for a package manager update after a network change (for example, when connecting to a VPN).
	- Fixed measuring of the UTC Unix Epoch time.
	- Fixed transferring of the system information to the UMS.
	- Fixed a rare case where remote manager stopped responding if multiple files failed download.

- **Dual Boot BC/DR (IGEL OS)**

	- Fixed BC&DR boot menu falling back to text mode due to missing theme files
	- Fixed the dual boot loader not recognizing Windows boot entries containing hexadecimal digits.

- **IGEL Desktop**

	- Fixed desktop folders for sessions that could not be opened.
	- Fixed mixed colors in tray panel for certain theme and color combinations.
	- Fixed  bug of using non-supported display resolutions by filtering them out.
	- Fixed broken input in captive portal window for wireless networks.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```


----

## 2026-07-31 - [12.10.0](https://app.igel.com/app/base_system/12.10.0)

```
The new BUILD 12.10.0 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.35 #mainline-lxos12-g1781001272     |
| Xorg X11 Server                           | 21.1.23-1igel1780396689          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |
```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.9.0

## New Features
- Added new configuration parameters for the Bluetooth device allow list based on Manufacturer ID or Service UUID.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |  Tooltip      |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  Devices > Bluetooth > Access Control  |  Service UUIDs  |  devices.bluetooth.access_control.cod_filter%.service_uuids  |  string  |  empty (default)  |  Enter allowed Service UUIDs in 128-bit format. Each one on a single line.  |
|  Devices > Bluetooth > Access Control  |  Manufacturer ID  |  devices.bluetooth.access_control.cod_filter%.manufacturer_key  |  string  |  empty (default)  |  Enter allowed Manufacturer ID Hex (e.g. 0x004c)  |

```
- Removed obsolete certificates in /wfs/client-certs folder.
- Removed legacy, unused OpenSSL 1.1 binaries from base system.
- **App Management**
	- Added a parameter to disable default repositories. The parameter disables all repositories with a priority of 110 or lower, built-in repositories, and repositories provided by UMS as an update proxy.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  System > Update  |  `Disable default repositories`  |  `update.disable_default_repos`  |  bool  |  enabled / *disabled* (default)  |

```
- **Network**

	- Added and updated setup panels for configuring network bonding.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `LACP rate`  |  `network.interfaces.bonding.bond%.lacp_rate`  |  |  *slow*  | [fast (1s)]  |
|  Network > LAN Interfaces > Ethernet > Interface N  |  `Bonding group`  |  `network.interfaces.ethernet.device%.bond_index`  |  integer  |  empty *Default*  |  |
|  Network > LAN Interfaces > Ethernet > Interface N  |  `This is the primary device in the bond`  |  `network.interfaces.ethernet.device%.bond_primary`  |  bool  |  enabled / *disabled* (default)  |  |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `Bond mode`  |  `network.interfaces.bonding.bond%.mode`  |  |  *active-backup*  |  [active-backup] |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `Bond link monitoring`  |  `network.interfaces.bonding.bond%.link_monitoring`  |  |  *MII*  | [balance-rr][802.3ad][balance-xor][balance-tlb][balance-alb][broadcast]  |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `ARP targets`  |  `network.interfaces.bonding.bond%.arp_targets`  |  string  |  empty *Default*  |  [MII] |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `Monitoring frequency (ms)`  |  `network.interfaces.bonding.bond%.monitoring_frequency`  |  integer  |  100 *Default*  | [ARP]  |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `Link up delay (ms)`  |  `network.interfaces.bonding.bond%.link_up_delay`  |  integer  |  0 *Default*  |  |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `Link down delay (ms)`  |  `network.interfaces.bonding.bond%.link_down_delay`  |  integer  |  0 *Default*  |  |
|  Network > LAN Interfaces > Bonding groups > Group N  |  `Transmit hash policy`  |  `network.interfaces.bonding.bond%.xmit_hash_policy`  |  |  *layer2*  |  [layer2] |

```
- **Smartcard**

	- Added the required components to access smartcards with GPG.
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| Debug Level | system.security.gpg.scdaemon.debug-level | none (default) |
| UI program for PIN Entry | system.security.gpg.pinentry-program | /bin/pinentry-qt (default) / /bin/pinentry-curses |
| Debug Level | system.security.gpg.debug-level | none (default) |
| Use shared mode to access the card via PC/SC | system.security.gpg.scdaemon.pcsc-shared | true (default) / false |

```
	- Added a parameter to enable / disable support for the Kerberos smart card PKINIT PAChecksum2 extension. This parameter must be enabled for Windows Server 2025 and later.
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| Send PAChecksum2 in PKINIT | auth.krb5.realms.pkinit.pkinit_send_pachecksum2 | true(default)/false |

```
- **Driver**

	- Added the Linux Dispersive (VTC) kernel driver module.

- **Audio**

	- Added the ability to set the default audio device based on rules set in the setup.
	  - Each rule has a priority and the rule with the highest priority that matches an available audio device gets applied.
	  - Rules get applied if either, the rules change, or an audio device was added or removed.
	  - Existing ways to set the default audio device (force default after reboot and default port selector) are still supported, but the new rules, if set, take priority over the old ways.
	  - To get a list of all available devices on the current system `igel-default-sound-setter --list` can be called, which returns a list grouped by input and output devices.
	  - New parameters:
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  Devices > Audio > Options  |  `Profile`  |  `userinterface.sound.default_input.rules%.device_profile`  |  string  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Priority`  |  `userinterface.sound.default_output.rules%.priority`  |  integer  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Type`  |  `userinterface.sound.default_output.rules%.type`  |  |  **  |  [Class][Device]  |
|  Devices > Audio > Options  |  `Class`  |  `userinterface.sound.default_output.rules%.class`  |  |  **  |  [HDMI / DisplayPort][Speakers][Headphones]  |
|  Devices > Audio > Options  |  `Card`  |  `userinterface.sound.default_output.rules%.device_card`  |  string  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Port`  |  `userinterface.sound.default_output.rules%.device_port`  |  string  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Profile`  |  `userinterface.sound.default_output.rules%.device_profile`  |  string  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Priority`  |  `userinterface.sound.default_input.rules%.priority`  |  integer  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Type`  |  `userinterface.sound.default_input.rules%.type`  |  |  **  |  [Class][Device]  |
|  Devices > Audio > Options  |  `Class`  |  `userinterface.sound.default_input.rules%.class`  |  |  *auto*  |  [Microphone][Headset microphone]  |
|  Devices > Audio > Options  |  `Card`  |  `userinterface.sound.default_input.rules%.device_card`  |  string  |  empty *Default*  |  |
|  Devices > Audio > Options  |  `Port`  |  `userinterface.sound.default_input.rules%.device_port`  |  string  |  empty *Default*  |  |

```
- **Hardware**

	- Added hardware support for Lenovo ThinkPad T14 Gen 6 (Intel).
	- Added hardware support for Microsoft Surface Pro 10.
	- Added hardware support for Dell Pro Slim QCS1250.
	- Added hardware support for Caitron CT13S10.
	- Added hardware support for Dell Pro Micro Thin Client Q9M1260
	- Added hardware support for Lenovo L13 2-in-1 Gen 6 (AMD).
	  - Added special function key support for Lenovo L13 2-in-1 Gen 6 (AMD):
	  - F1: Volume mute
	  - F2: Volume down
	  - F3: Volume up
	  - F4: Microphone mute
	  - F5: Brightness down
	  - F6: Brightness up
	  - F7: Display configuration
	  - F8: Mode (power)
	  - F9: Screenshot (+CTRL)
	  - F10: Snipping tool (+CTRL)
	  - F12: Jump to browser URL (+CTRL)
	- Added support for Lenovo ThinkPad USB4 Dock 5000
	- Added support for Lenovo Thunderbolt 4 Smart Dock Gen 2 7500

- **Accessibility**

	- Added DPI settings to the Accessibility Tray App.
	  - Affected parameters: `x.xserver0.dpi` and `x.server0.auto_dpi`

- **Dual Boot BC/DR (IGEL OS)**

	- Updated the BC&DR boot menu design.
	- Improved BC&DR boot recovery.
	- Added BC&DR Emergency Mode support.

- **IGEL Desktop**

	- Added a D-Bus API for the Display Configuration.
	- Added a parameter to show only managed printers in the Printer Tray App.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Show only managed printers`  |  `userinterface.system_tray.printer.show_only_managed_printers`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added a parameter to configure taskbar elements, such as showing or hiding the Start menu button and the Quick Start panel.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |  Tooltip    |  Tooltip  |
| ------ | ------ | ------ | ------ | ------ | ------ | ------ |
|  User Interface > Desktop > Taskbar Items and User Interface > Appliance Mode  |  `Show quick start panel`  |  `windowmanager.wm%.variables.show_quick_start_panel`  |  bool  |  *enabled* (default) / disabled  |  Show start menu button in the corner of the taskbar  |  Whether to show quick start icons in the taskbar  |
|  User Interface > Desktop > Taskbar Items and User Interface > Appliance Mode  |  `Show start menu button`  |  `windowmanager.wm%.variables.show_startmenu_button`  |  bool  |  *enabled* (default) / disabled  |  Show start menu button in the corner of the taskbar  |  |

```
	- Added IGEL OS support for Appliance Mode, configurable on setup page User Interface > Appliance Mode.
	- Added the parameter `system.powersave.backlight_percentage` to control the backlight of supported monitors using a percentage value from 0 till 100.
	  - The parameter can be changed by the user via a slider in the battery tray application. The visibility of this slider can be controlled with `userinterface.system_tray.battery.brightness_slider`.
	  - New parameters:
```

|  Parameter  |  Registry   |  Type       |  Value      |  IGEL Setup  |
| ------ | ------ | ------ | ------ | ------ |
|  `Show brightness slider in battery tray app`  |  `userinterface.system_tray.battery.brightness_slider`  |  integer  |  true *Default* / false  |  System > Power Options > Display > Brightness Reduction  |
|  `Set the brightness of all supported monitors to the specified percentage value`  |  `system.powersave.backlight_percentage`  |  integer  |  0 *Default*  |  System > Power Options > Display > Brightness Reduction  |

```
	- Added hotkeys definition for increasing and decreasing brightness on User Interface > Hotkeys. The brightness change step is 10% in both directions.
	  - The hotkeys are disabled by default.
	  - The default hot key for increase is <Ctrl|Alt + b>
	  - The default hot key for decrease is <Ctrl|Alt|Shift + b>
	- Added the Manrope font family
	- Added a `backlight-manager` tool to control the backlight of internal and external monitors. The tool supports the following actions:
	  - `get-supported-outputs`: List backlight-capable outputs. Prints "internal" when the internal panel supports brightness control.
	  - `get-brightness <output|internal>`: Print the current brightness for a named external output or the internal panel.
	  - `set-brightness <output|internal|all> [0-100]`: Set the brightness for a for a named external output or the internal panel or all supported monitors.
	- Added a password visibility toggle for password and PIN fields in the Active Directory/Kerberos and Local User logon and screen lock dialogs. The toggle can be configured using the following parameter:
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security > Logon > Local User | Show password visibility toggle button | sessions.xlock0.options.show_password_toggle | false(default)/true |
| Security > Logon > Active Directory/Kerberos |  |  |  |

```
- **IMC**

	- Added support for IGEL Managed Container (IMC) app.

## Security Fixes

- Fixed xdg-dbus-proxy security issue CVE-2026-34080.
- Fixed libarchive security issues CVE-2026-5121, CVE-2026-4426 and CVE-2026-4424.
- Fixed openvpn security issues CVE-2026-40215 and CVE-2026-35058.
- Fixed lcms2 security issue CVE-2026-41254.
- Fixed libpng1.6 security issue CVE-2026-34757.
- Fixed webkit2gtk security issues CVE-2026-20676, CVE-2026-20652, CVE-2026-20644, CVE-2026-20636, CVE-2026-20635, CVE-2026-20608, CVE-2025-43511, CVE-2025-43457 and CVE-2025-43214.
- Fixed wpewebkit security issues CVE-2026-28871, CVE-2026-28861, CVE-2026-28859, CVE-2026-28857, CVE-2026-20691, CVE-2026-20676, CVE-2026-20665, CVE-2026-20664, CVE-2026-20652, CVE-2026-20644, CVE-2026-20643, CVE-2026-20636, CVE-2026-20635, CVE-2026-20608, CVE-2025-46299, CVE-2025-43511, CVE-2025-43457, CVE-2025-43441, CVE-2025-43438, CVE-2025-43433, CVE-2025-43214, CVE-2025-43213, CVE-2025-31277, CVE-2025-31223 and CVE-2023-43010.
- Fixed dnsmasq security issues CVE-2026-5172, CVE-2026-4893, CVE-2026-4892, CVE-2026-4891, CVE-2026-4890 and CVE-2026-2291.
- Fixed krb5 security issues CVE-2026-40356 and CVE-2026-40355.
- Fixed bind9 security issues CVE-2026-5950, CVE-2026-5946, CVE-2026-3592 and CVE-2026-3039.
- Fixed gvfs security issues CVE-2026-28296 and CVE-2026-28295.
- Fixed glibc security issues CVE-2026-4438, CVE-2026-4437, CVE-2026-4046, CVE-2026-0915, CVE-2026-0861 and CVE-2025-15281.
- Fixed libcap2 security issue CVE-2026-4878.
- Fixed libexif security issues CVE-2026-40386, CVE-2026-40385 and CVE-2026-32775.
- Fixed libgcrypt20 security issue CVE-2026-41989.
- Fixed haveged security issue CVE-2026-41054.
- Fixed nghttp2 security issue CVE-2026-27135.
- Fixed openjpeg2 security issue CVE-2026-6192.
- Fixed python3.11 security issues CVE-2026-1299, CVE-2026-0865, CVE-2026-0672, CVE-2025-8291, CVE-2025-8194, CVE-2025-6075, CVE-2025-6069, CVE-2025-4516, CVE-2025-15282, CVE-2025-13837, CVE-2025-13836, CVE-2025-12084 and CVE-2025-11468.
- Fixed taglib security issue CVE-2023-47466.
- Fixed rsync security issues CVE-2026-43620, CVE-2026-43619, CVE-2026-43618, CVE-2026-43617 and CVE-2026-29518.
- Fixed sed security issue CVE-2026-5958.
- Fixed samba security issues CVE-2026-2340, CVE-2026-3012, CVE-2026-3238, CVE-2026-4480 and CVE-2026-4408.
- Fixed libvncserver security issue CVE-2026-44988.
- Fixed openssl security issues CVE-2026-9076, CVE-2026-7383, CVE-2026-45447, CVE-2026-45446, CVE-2026-45445, CVE-2026-42770, CVE-2026-42766, CVE-2026-34182, CVE-2026-34180 and CVE-2026-28388.
- Updated ca-certificates to version 20260601.
- Fixed xorg-server security issues CVE-2026-50256, CVE-2026-50257, CVE-2026-50258, CVE-2026-50259, CVE-2026-50260, CVE-2026-50261, CVE-2026-50262 and CVE-2026-50263.
- Fixed ffmpeg security issue CVE-2026-40962.
- Fixed gst-plugins-good1.0 security issues CVE-2026-5056, CVE-2026-46470 and CVE-2026-46469.
- Fixed opensc security issue CVE-2026-10275.
- Fixed libwebsockets security issue CVE-2026-10650.
- Fixed poppler security issues CVE-2026-10118, CVE-2025-52885 and CVE-2025-43718.
- Updated Kernel to 6.18.35 LTS version to fix security issues.

## Resolved Issues

- Fixed wrong position of tray context menu for printerlogic.
- Fixed autostart notification of sessions in case session restart is active.
- Fixed issue with Czech keyboard layout.
- Fixed Thunar file manager to run in restricted mode by default in IGEL OS. All security restrictions are enforced automatically without requiring command-line flags.
  - Whats's restricted (by design):
    - The IGEL OS file system and user home directory are not accessible from the sidebar;
    - The location bar is read-only (no manual path entry);
    - File creation, renaming and linking are disabled;
    - Context menus (right-click) are disabled;
    - The "Open With" application chooser is disabled;
    - Network browsing is removed;
    - Terminal access is disabled.
  - The sidebar can be configured via setup register keys (used e.g. by MTP app):
```

|  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ |
|  `Sidebar Visibility`  |  `userinterface.fileman.sidebar`  |  string  |  *Auto*  |  [Auto][Off][On]  |
|  `Directory to add in the sidebar`  |  `userinterface.fileman.places%.path`  |  string  |  empty *Default*  |  |
|  `Directory's icon path`  |  `userinterface.fileman.places%.icon`  |  string  |  empty *Default*  |  |

```
    - `Sidebar Visibility`: The default value makes the sidebar automatically show only when a removable device is connected. When no removable device is being detected while the sidebar is present, a placeholder "(No devices connected)" will be visible.
    - `Directory to add in the sidebar`: allows configuring a shortcut entry in the sidebar "PLACES" section; it is an absolute path to the directory.
    - `Directory's icon path`: (Optional) absolute path to a custom icon (.png, .svg, .ico, .jpg).
  - Command-Line Options changes:
    - -S (--strip_down) is now a no-op (stripped down/restricted mode is the default).
        -- Passing -S is accepted silently for backward compatibility.
    - -m, -s, -p, -l (force visibility of menubar, statusbar, sidepane, location bar) remain available and work as before.
    - -i (--limit_folder) and -N (--limit_folder_name) remain available and work as before.
- Fixed Hyper-V guest OS capabilities (Hyper-V is not officially supported).

- **AVD**

	- Fixed AVD not restarting automatically after resuming from suspend.

- **App Management**

	- Fixed IGEL App deployment when `Action after app assignment from UMS` was set to `Nothing` and devices were moved between directories in UMS with different IGEL App assignments.

- **Network**

	- Reverted the default network interface order for Dell Optiplex 3000 devices.

- **Citrix NSGClient**

	- Fixed wrong position for tray context menu of Citrix Secure access client.

- **HID**

	- Fixed issue with HP SmartCard keyboards which needed an extra key press to wake up at boot. Affected models:
	    - TPC-C001K
	    - SK-2027

- **Audio**

	- Fixed H.264 video decoding caused by a missing GStreamer videoparser plugin.

- **Hardware**

	- Fixed touchpad support for the Lenovo T14 Gen 6 with Intel Lunar Lake CPU.
	- Fixed flickering of full-HD webcam (Logitech HD Pro Webcam C920)

- **Remote Management**

	- Fixed log collection via UMS hanging for an extended period if X11 or a user systemd session was no longer available.
	- Fixed Custom Corporate Identity (CI) not being applied after upgrading from IGEL OS 11 to IGEL OS 12.
	- Fixed measuring of the UTC Unix Epoch time.
	- Fixed a possible crash while registering unknown apps in the UMS.

- **Accessibility**

	- Fixed "Set DPI" not taking effect.

- **Dual Boot BC/DR (IGEL OS)**

	- Fixed the dual boot loader not recognizing Windows boot entries containing hexadecimal digits.
	- Improved the reliability of EFI partition operations to help maintain filesystem integrity during installation and update.
	- Improved command processing between IGEL Dual Boot and RMAgent and UMS by automatically handling UTF-8 BOM characters in exchanged messages.

- **IGEL Desktop**

	- Fixed wrong position of tray context menu for FortiClient.
	- Fixed login window offset for specific taskbar configurations.
	- Fixed wrongly rendered tray icons.
	- Fixed automatic Bluetooth device pairing after a system restart or resume from suspend.
	- Removed unneeded scrollbar in battery tray app below brightness slider.
	- Fixed broken input in captive portal window for wireless networks.
	- Fixed password field formatting when Kerberos extended login is enabled

- **TC Setup**

	- Fixed wrong display of multiline elements in Setup.
	- Fixed bug where space could not be entered into password field of TC-Setup login dialog.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.
- On laptops with the lid closed, the Device Encryption unlock dialog is displayed on the closed internal display and is not shown on external monitors connected through a docking station.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes
	- OSC installation is not supported on devices with 2 GB RAM.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**
	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Automatic screen rotation is not supported on CAITRON CT13S10 (Microsoft Surface Pro 10) devices.
	- Using six or more displays on HP T740 / T755: Repeated hot-plug or display reconfiguration events may cause the system to run out of memory, resulting in system instability or requiring a reboot.

- **Remote Management**

	- Copying a saved certificate profile in IGEL Setup invalidates the original profile's challenge password.
	    - Workaround: Re-enter the challenge password on the original profile.
	- (For UMS versions older than 12.13.100) Certificate Enrollment may fail when the subject field contains an email address e.g. "E=user@example.com".
	    - Workaround: Use the email address field in the Subject Alternative Name (SAN) instead.

- **VNC**

	- VNC shadowing sessions become noticeably less responsive while the client device is in monitor standby (DPMS) mode. Normal responsiveness returns when the monitor wakes.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- Screen Reader is not supported in TC Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-06-24 - [12.9.0 PR3](https://app.igel.com/app/base_system/12.9.0+3)

```
The new BUILD 12.9.0 PR3 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1778149837    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```
Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.9.0 PR 2

## New Features

- Added DPI settings into Accessibility tray app.
  - Affected parameters: `x.xserver0.dpi` and `x.server0.auto_dpi`

## Resolved Issues

- Fixed Bluetooth devices becoming unpaired and disconnected after device configuration changes.
- Fixed paired Bluetooth devices not being retained across reboots.
- Fixed dynamicParam for app.honeywell_utc.sound.touch_sink.device_name not writing device name to configuration

- **App Management**

	- Fixed: App and base OS installation failed with DEV license on IGEL OS versions above 12.7.3 when the device was not connected to UMS.

- **Multimedia**

	- Fixed H.264 video decoding failures caused by a missing GStreamer video parser plugin.

- **IGEL Desktop**

	- Fixed desktop folders for sessions that could not be opened.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- Corporate identity files are not copied on the device
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- No support for the Screen Reader in TC Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-06-17 - [12.8.2 PR1](https://app.igel.com/app/base_system/12.8.2+1)

```
The new BUILD 12.8.2 PR1 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1778149837    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```
Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.2 LTS

## Resolved Issues

- **IGEL Desktop**
	- Fixed desktop folders for sessions that could not be opened.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- **OSC Installer**
	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.
- **Setup Assistant**
	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-06-16 - [12.9.0 PR2](https://app.igel.com/app/base_system/12.9.0+2)

```
The new BUILD 12.9.0 PR2 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:
```

Supported Devices  
-------------------------------------------------------------------------------

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1778149837    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```
Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.9.0 PR 1

## Resolved Issues

- Fixed Bluetooth devices becoming unpaired and disconnected after device configuration changes.
- Fixed paired Bluetooth devices not being retained across reboots.
- **Multimedia**
	- Fixed H.264 video decoding failures caused by a missing GStreamer video parser plugin.

- **IGEL Desktop**

	- Fixed desktop folders for sessions that could not be opened.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- Corporate identity files are not copied on the device
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- No support for the Screen Reader in TC Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-06-11 - [12.8.2](https://app.igel.com/app/base_system/12.8.2)

```
The new BUILD 12.8.2 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:

Supported Devices  
-------------------------------------------------------------------------------
```

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1778149837    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```
Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.1

## New Features

- Added TPM-based device encryption support for HP Elite mt645 G8 Mobile Thin Client. Secure Boot must be enabled. (requires 12.8.2 and above; downgrades below 12.8.2 are not supported)
- **Smartcard**
	- Added vendor maintained driver for Circle and some Imprivata branded smartcard and RFID readers. The new driver should fix some problems, e.g. start up of the reader after boot.
	  Supported readers are: CIR115 ICC, Idaxis SecurePIV, CCR7115 ICC, CIR115 CT, CIR125 ICC, CCR7125 ICC, CIR135 ICC, CCR7135 ICC, CIR215 PICC, CIR215 CL, CIR215 CL, CIR215 CL, CIR315 Dual & 1S, CIR315, CIR315 CL, CIR315 DI, CIR315 IMP, CIR315-SE CL, Idaxis SecureTouch, CCR7315, USBNFC4, CIR415 CL & 1S, CIR415 CL, CIR515 ICC, CIR615 CL & 1S, CIR615 CL, CIR715 Dual

- **IGEL Desktop**

	- Added internal API for raising windows above IAFI lock-screen.

## Security Fixes
- Fixed Kernel security issue CVE-2026-31431 also known as copy fail.
- Fixed xdg-dbus-proxy security issue CVE-2026-34080.
- Fixed gdk-pixbuf security issue CVE-2026-5201.
- Fixed lcms2 security issue CVE-2026-41254.
- Fixed nghttp2 security issue CVE-2026-27135.
- Fixed ntfs-3g security issue CVE-2026-40706.
- Fixed libpng1.6 security issue CVE-2026-34757.
- Fixed tiff security issue CVE-2026-4775.
- Fixed dnsmasq security issues CVE-2026-5172, CVE-2026-4893, CVE-2026-4892, CVE-2026-4891, CVE-2026-4890 and CVE-2026-2291.
- Fixed libarchive security issues CVE-2026-5121, CVE-2026-4426, CVE-2026-4424 and CVE-2026-4111.
- Fixed krb5 security issues CVE-2026-40356 and CVE-2026-40355.
- Fixed openssh security issues CVE-2026-35414, CVE-2026-35388, CVE-2026-35387, CVE-2026-35386 and CVE-2026-35385.
- Fixed openvpn security issues CVE-2026-40215 and CVE-2026-35058.

## Resolved Issues

- Fixed possible coredumps during logoff
- Fixed incorrect error message displayed when a user entered an incorrect password during AD login.
- Removed the unsupported display resolution 800x600 from the list of available display resolutions.
- Fixed incorrect decimal separator for Polish(Programmers) keyboard layout from dot to comma.
- Fixed system freezes caused by firmware hangs on affected AMD devices using the amdgpu driver (including Lenovo T14 Gen 6 AMD) by backporting three upstream kernel commits.
  - Added a potential workaround for the freezes by disabling CWSR (see below) on affected AMD Krackan Point devices using the amdgpu driver (including Lenovo T14 Gen 6 AMD).
  - Added new setup parameter `x.drivers.amdgpu.cwsr_enable` to allow forcing the Compute Wave Store and Resume (CWSR) feature/optimization on or off. By default, the kernel setting is used (enabled if supported).
  - Added new setup parameter `x.drivers.amdgpu.gpu_recovery` to allow toggling a `amdgpu_gpu_recover` file in debugfs - which can be **read** to force a GPU reset - on or off. By default, the kernel setting is used (disabled).
```

|  IGEL Setup  |  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  System > Registry       |  `Enable support for GPU recovery, which is performed by reading the debugfs file amdgpu_gpu_recover. Resetting the GPU using this mechanism is risky and may result in data loss  especially if compute applications are running at the time of the reset.`  |  `x.drivers.amdgpu.gpu_recovery`  |  [Default][Enable][Disable]  |  *Default*  |

```
- Fixed slow default mouse speed.
- Fixed an issue that prevented tray applications from being accessible on the login screen.
- Improved Device Encryption activation for TPM PCR auto-unlock.
- Fixed parameter parsing issues that could lead to settings being lost.

- **OSC Installer**

	- Fixed migration of legacy settings in OS12 Creator when "Migrate Old Settings" was disabled.

- **App Management**

	- Fixed an issue that could cause devices to enter an update loop when upgrading from IGEL OS 12.7.1 to 12.7.2 with UMS configured as a proxy and App Portal configured as a fallback source.
	- Fixed an issue that could cause devices to install the latest Base OS on reboot after a new Base App was assigned, even when "Update.Action after app assignment from UMS" was set to "Nothing" (`update.autoactivate_future_config=nothing`), requiring an additional step to download and activate new apps.
	- Fixed an issue where devices migrated from IGEL OS 11 could become stuck in an update loop on IGEL OS 12 (12.8.0 and earlier), preventing updates from completing as expected.

- **HID**

	- Fixed issue that USB-ports show up as "usbusbX-portX" and don't get configured properly in "fix_touchscreen_matrix show" for certain ports.

- **CUPS Printing**

	- Fixed invisible "stop print job" button in printer tray app.

- **Audio**

	- Updated KB article about default audio device configuration:  https://kb.igel.com/en/igel-os-base-system/current/audio-in-igel-os-12
	  - With this new parameter the last default audio device is restored after reboot:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Force default audio device after reboot`  |  `multimedia.force_default_after_reboot`  |  bool  |  enabled / *disabled* (default)  |

```
- **Hardware**

	- Fixed Microphone Mute special key on supported HP devices.
	- Fixed and improved touchscreen mapping format for multi-touchscreen setups:
	 Touchscreens can now be mapped to displays by their XInput device name in addition to the existing USB port path based configuration.
	    - This can improve stability when USB port paths change, for example when using docking stations.
	    - The existing USB path based format remains supported and has priority over name-based entries.
	    - Name-based mapping requires each touchscreen to have an unique XInput device name.

- **Remote Management**

	- Fixed possible stale connection to the local VNC or Telnet service while tunneling to the UMS through a remote management connection.
	- Fixed and optimized applying of assigned certificate files.

- **IGEL Desktop**

	- Fixed crash of cancelled password dialog for sessions.
	- Fixed wrong color of auto-hidden taskbar (not respecting current theme).
	- Added two new instances to `sessions.wmcommands` for tiling a local window to the left / right.
```

|  IGEL Setup  |  Parameter  |  Registry  |
| ------ | ------ | ------ |
|  User Interface > Hotkeys    |  `Tile Window to the right of the screen`        |  `sessions.wmcommands18`              |
|  User Interface > Hotkeys    |  `Tile Window to the left of the screen`        |  `sessions.wmcommands17`              |

```
	- Fixed inconsistent behavior between different tray apps when clicking on tray app icons.
	- Fixed bug where non-allowed windows raised above IAFI lock screen.
	- Fixed taskbar to use available space after collapsing and expanding tray panel.
	- Fixed Accessibility and Time-Date tray to not cover title and navigation link with scrollable content.
	- Fixed display configuration hot-plug issues by clearing display cache when monitors are added or removed.
	- Fixed screen flickering caused by premature restart of system components while display changes are still running
	- Fixed missing contrast of highlighted text in input fields for IGEL Dark theme
	- Fixed wrong IAFI lock-screen in multi-monitor setups.
	- Fixed wrong alignment of dual-monitor setups after configuring displays in TC-Setup.

- **SSO**

	- Refined error message logged during sso login

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-06-10 - [12.9.0 PR1](https://app.igel.com/app/base_system/12.9.0+1)

```
The new BUILD 12.9.0 PR1 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:

Supported Devices  
-------------------------------------------------------------------------------
```

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1778149837    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.9.0

## Resolved Issues

- Fixed Bluetooth devices becoming unpaired and disconnected after device configuration changes.
- Fixed paired Bluetooth devices not being retained across reboots.

## Known Issues

- The Display Settings setup page does not yet provide a Monitor Info button.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- Corporate identity files are not copied on the device
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to Never.
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitors orientation to Inverted can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- No support for the Screen Reader in TC Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With Taskbar auto hide set to Always the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-06-08 - [12.9.0](https://app.igel.com/app/base_system/12.9.0)

```
The new BUILD 12.9.0 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:

Supported Devices  
-------------------------------------------------------------------------------
```

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions

-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1778149837    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.0

## New Features

- Added support for Bluetooth Access Control with Bluetooth device filter rules. When Bluetooth Access Control is enabled, only devices matching the configured whitelist rules can be paired and connected. Devices that were previously paired but no longer match the configured "Major Class of Device" and "Minor Class of Device" criteria are automatically unpaired and disconnected:
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  Devices > Bluetooth > Access Control  |  `Class of Device Whitelist`  |  `devices.bluetooth.access_control.cod_filter%`  |   |   |
|  Devices > Bluetooth > Access Control  |  `Enable Bluetooth Access Control`  |  `devices.bluetooth.access_control.enabled`  |  bool  |  enabled / *disabled* (default)  |

```
- Added TPM-based device encryption support for HP Elite mt645 G8 Mobile Thin Client. Secure Boot must be enabled. (requires 12.8.2 and above; downgrades below 12.8.2 are not supported)
- Added a dual-signed shim bootloader (Microsoft 2011 and 2023) to ensure Secure Boot compatibility on both legacy and newer systems as the 2011 certificates start expiring in June 2026.

- **OSC Installer**

	- Added: The new `modify_osc_image` tool allows customization of OSC installation images. It can be used to preinstall applications, certificates, and settings, as well as to enable unattended installations.
	- Note: Use this tool with caution. Installing an OSC image overwrites existing operating system installations and data partitions on the target device.
	- Added: The new `modify_osc_image` tool now allows configuring the default action after an OSC installation. Administrators can choose whether the system reboots or shuts down once the installation has completed. The default behavior remains shutdown.

- **App Management**

	- Added HTTPS support for deployments and updates performed through the Distributed Peer Update feature.

- **Network**

	- Added: To provide network bonding functionality, the following registry keys have been added to the system configuration:
```

|  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ |
|  `LACP rate`  |  `network.interfaces.bonding.bond%.lacp_rate`  |  |  *slow*  | [fast (1s)]  |
|  `Bond index`  |  `network.interfaces.ethernet.device%.bond_index`  |  integer  |  empty *Default*  |  |
|  `This is the primary device in the bond`  |  `network.interfaces.ethernet.device%.bond_primary`  |  bool  |  enabled / *disabled* (default)  |  |
|  `Bond mode`  |  `network.interfaces.bonding.bond%.mode`  |  |  *active-backup*  |  [active-backup] |
|  `Bond link monitoring`  |  `network.interfaces.bonding.bond%.link_monitoring`  |  |  *MII*  | [balance-rr][802.3ad][balance-xor][balance-tlb][balance-alb][broadcast]  |
|  `ARP targets`  |  `network.interfaces.bonding.bond%.arp_targets`  |  string  |  empty *Default*  |  [MII] |
|  `Monitoring frequency (ms)`  |  `network.interfaces.bonding.bond%.monitoring_frequency`  |  integer  |  100 *Default*  | [ARP]  |
|  `Link up delay (ms)`  |  `network.interfaces.bonding.bond%.link_up_delay`  |  integer  |  0 *Default*  |  |
|  `Link down delay (ms)`  |  `network.interfaces.bonding.bond%.link_down_delay`  |  integer  |  0 *Default*  |  |
|  `Transmit hash policy`  |  `network.interfaces.bonding.bond%.xmit_hash_policy`  |  |  *layer2*  |  [layer2] |

```
- **WiFi**

	- Added new parameter for showing only managed wireless networks in the wifi tray app.
	When enabled, the user cannot connect to unmanaged SSIDs.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Show only managed wireless networks`  |  `network.interfaces.wirelesslan.device0.show_only_managed_ssids`  |  bool  |  enabled / *disabled* (default)  |

```
- **Smartcard**

	- Added a smartcard username hint field at AD/Kerberos logon with smartcard. This enables the user to log in to accounts other than those registered in the smartcard certificate. To enable this feature, configure the following parameter:
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security>Logon>Active Directory/Kerberos | Enable smartcard username hint | auth.login.smartcard_userhint | true/false(default) |

```
	- Added option "No action" to Smartcard removal action parameter. When selected, no action is performed when the smart card is removed.
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security>Logon>Active Directory/Kerberos | Smartcard removal action | auth.login.sc_removal_action | log out(default)/lock device/no action |

```
	- Added vendor maintained driver for Circle and some Imprivata branded smartcard and RFID readers. The new driver should fix some problems, e.g. start up of the reader after boot.
	  Supported readers are: CIR115 ICC, Idaxis SecurePIV, CCR7115 ICC, CIR115 CT, CIR125 ICC, CCR7125 ICC, CIR135 ICC, CCR7135 ICC, CIR215 PICC, CIR215 CL, CIR215 CL, CIR215 CL, CIR315 Dual & 1S, CIR315, CIR315 CL, CIR315 DI, CIR315 IMP, CIR315-SE CL, Idaxis SecureTouch, CCR7315, USBNFC4, CIR415 CL & 1S, CIR415 CL, CIR515 ICC, CIR615 CL & 1S, CIR615 CL, CIR715 Dual

- **Hardware**

	- Added hardware support for Lenovo V105q.
	- Added support for Braille displays with Orca screenreader.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Range      |  Value      |  Type       |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Screen Reader > Braille      |  `Show Braille Monitor in Orca.`  |  `windowmanager.a11y.screenreader.braille.show_braille_monitor`  |  [None][Dot 7][Dot 8][Dots 7 and 8]  |  enabled / *disabled* (default)  |  bool  |

```
	- Added prerequisite components for future Microsoft Surface Pro 10 support by integrating missing kernel modules (battery, touchscreen, hardware buttons, auto-rotation). The device is not yet officially supported.

- **Remote Management**

	- Added initial support for UMS Persona Profiles.
	- Added the option "Challenge Password" in the certificate enrollment over UMS as CA proxy if the CA configured for using SCEP as enrollment protocol.
	- Added "Challenge Password" parameter to certificate enrollment over UMS as CA proxy.

- **IGEL Desktop**

	- Added internal API for raising windows above IAFI lock-screen.

## Security Fixes

- Backported kernel changes from 6.18.18 to fix CrackArmor security issues.
- Fixed nss security issue CVE-2026-2781.
- Fixed libinput security issues CVE-2026-35094 and CVE-2026-35093.
- Fixed gst-plugins-ugly1.0 security issues CVE-2026-2922 and CVE-2026-2920.
- Fixed libvncserver security issues CVE-2026-32854 and CVE-2026-32853.
- Fixed inetutils security issue CVE-2026-32772.
- Fixed openssh security issues CVE-2026-35414, CVE-2026-35388, CVE-2026-35387, CVE-2026-35385 andCVE-2026-3497.
- Fixed openvpn security issue CVE-2025-15497.
- Fixed opensc security issues CVE-2025-66215, CVE-2025-66038, CVE-2025-66037, CVE-2025-49010 and CVE-2025-13763.
- Fixed bind9 security issues CVE-2026-1519 and CVE-2025-13878.
- Fixed libpng1.6 security issues CVE-2026-33636, CVE-2026-33416, CVE-2026-25646, CVE-2026-22801 and CVE-2026-22695.
- Fixed openssl security issues CVE-2026-31790, CVE-2026-31789, CVE-2026-28390, CVE-2026-28389, CVE-2026-28387, CVE-2026-22796, CVE-2026-22795, CVE-2025-69421, CVE-2025-69420, CVE-2025-69419, CVE-2025-69418, CVE-2025-68160 and CVE-2025-15467.
- Fixed libvpx security issues CVE-2026-2447 and CVE-2026-1861.
- Fixed python-urllib3 security issues CVE-2026-21441, CVE-2025-66418 and CVE-2025-50181.
- Fixed gst-plugins-base1.0 security issue CVE-2026-2921.
- Fixed gst-plugins-bad1.0 security issues CVE-2026-3086, CVE-2026-3084, CVE-2026-3082, CVE-2026-3081 and CVE-2026-2923.
- Fixed gst-plugins-good1.0 security issues CVE-2026-3085 and CVE-2026-3083.
- Fixed gdk-pixbuf security issue CVE-2026-5201.
- Fixed tiff security issue CVE-2026-4775.
- Fixed xorg-server security issues CVE-2026-34003, CVE-2026-34002, CVE-2026-34001, CVE-2026-34000 and CVE-2026-33999.
- Fixed libarchive security issue CVE-2026-4111.
- Fixed ntfs-3g security issue CVE-2026-40706.
- Fixed Kernel security issue CVE-2026-31431 also known as copy fail.

## Resolved Issues

- Fixed possible coredumps during logoff
- Fixed an incorrect error message that was displayed when an user entered an incorrect password during AD login.
- Fixed inability to log in after closing and reopening the laptop lid.
- Removed the unsupported display resolution 800x600 from the list of available display resolutions.
- Fixed incorrect decimal separator for Polish(Programmers) keyboard layout from dot to comma.
- Fixed freezes caused by firmware hangs on affected AMD devices using the amdgpu driver (including Lenovo T14 Gen 6 AMD) by backporting three kernel commits.
  - Added a potential workaround for the freezes by disabling CWSR (see below) on affected AMD Krackan Point devices using the amdgpu driver (including Lenovo T14 Gen 6 AMD).
  - Added new setup parameter `x.drivers.amdgpu.cwsr_enable` to allow forcing the Compute Wave Store and Resume (CWSR) feature/optimization on or off. By default, the kernel setting is used (enabled if supported).
  - Added new setup parameter `x.drivers.amdgpu.gpu_recovery` to allow toggling a `amdgpu_gpu_recover` file in debugfs - which can be **read** to force a GPU reset - on or off. By default, the kernel setting is used (disabled).
```

|  IGEL Setup  |  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  System > Registry       |  `Enable support for GPU recovery, which is performed by reading the debugfs file “amdgpu_gpu_recover”. Resetting the GPU using this mechanism is risky and may result in data loss — especially if compute applications are running at the time of the reset.`  |  `x.drivers.amdgpu.gpu_recovery`  |  [Default][Enable][Disable]  |  *Default*  |

```
- Fixed sporadic failure to mount USB memory sticks and other removable memory
- Fixed slow default mouse speed.
- Fixed degraded systemd status caused by igel-hooksd.service
- Fixed an issue that prevented tray applications from being accessible on the login screen.
- Improved Device Encryption activation for TPM PCR auto-unlock.
- Fixed parameter parsing issues that could lead to settings being lost.

- **OSC Installer**

	- Resolved an issue in OS12 Creator where legacy settings could be migrated despite "Migrate Old Settings" being disabled.
	- Fixed that the system powers down during the installation via PXE.
	- Fixed display of available licenses for license migration in IGEL OS Creator.
	- Fixed an issue where devices installed in PXE mode could shut down after installation instead of automatically rebooting.

- **AVD**

	- Fixed an issue where AVD did not restart automatically after resuming from suspend.

- **App Management**

	- Fixed an issue that could cause devices to enter an update loop when upgrading from IGEL OS 12.7.1 to 12.7.2 with UMS configured as a proxy and App Portal configured as a fallback source.
	- Fixed an issue that could cause devices to install the latest Base OS on reboot after a new Base App was assigned, even when "Update.Action after app assignment from UMS" was set to "Nothing" (`update.autoactivate_future_config=nothing`), requiring an additional step to download and activate new apps.
	- Fixed an issue where devices migrated from IGEL OS 11 could become stuck in an update loop on IGEL OS 12 (12.8.0 and earlier), preventing updates from completing as expected.
	- Fixed an issue that could overwrite migrated settings during OS installation.
	- Improved PXE installation reliability by ensuring network-based deployments follow the correct installation workflow.

- **Network**

	- Fixed a race condition in the global proxy configuration that could occur during network initialization and connectivity state changes.
	- Fixed an issue where changes to `network.global.reverse_pci_detection` only became effective after a reboot.

- **Smartcard**

	- Fixed smartcard PKCS#11 multiplexing library to work with Citrix CWA smartcard login.
	- Fixed Active Directory/Kerberos logon with smartcard to Windows Server 2025 based Active Directory domains.
	- Fixed instabilities in smart card daemon.

- **HID**

	- Fixed issue that USB-ports show up as "usbusbX-portX" and don't get configured properly in "fix_touchscreen_matrix show" for certain ports.

- **CUPS Printing**

	- Fixed invisible "stop print job" button in printer tray app.

- **Audio**

	- Updated KB article about default audio device configuration:  https://kb.igel.com/en/igel-os-base-system/current/audio-in-igel-os-12
	  - With this new parameter the last default audio device is restored after reboot:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Force default audio device after reboot`  |  `multimedia.force_default_after_reboot`  |  bool  |  enabled / *disabled* (default)  |

```
	- Support for Lenovo ThinkCentre Neo 50q Gen5: Fixed left and right sound channels not working as expected.

- **Hardware**

	- Fixed the Dell Wyse 5470 AIO side buttons for brightness control and display toggle.
	- Fixed Microphone Mute special key on supported HP devices.
	- Fixed and improved touchscreen mapping format for multi-touchscreen setups:
	 Touchscreens can now be mapped to displays by their XInput device name in addition to the existing USB port path based configuration.
	    - This can improve stability when USB port paths change, for example when using docking stations.
	    - The existing USB path based format remains supported and has priority over name-based entries.
	    - Name-based mapping requires each touchscreen to have an unique XInput device name.

- **Remote Management**

	- Fixed handling for 'Update on shutdown' command.
	- Fixed possible stale connection to the local VNC or Telnet service while tunneling to the UMS through a remote management connection.
	- Fixed reporting app state for apps marked for removal or installation on the next boot.
	- Fixed and optimized applying of assigned certificate files.
	- Fixed stopping of the remote management service during suspend.

- **IGEL Desktop**

	- Fixed wrong resolution shown in Display Identifier Window after changing resolution in Setup page User Interface > Display.
	- Fixed inconsistent behavior between different tray apps when clicking on tray app icons.
	- Fixed display configuration hot-plug issues by clearing display cache when monitors are added or removed.
	- Fixed: Always prioritize display settings set via UMS / TC-Setup over local settings after reboot.
	- Fixed missing contrast of highlighted text in input fields for IGEL Dark theme
	- Fixed screen flickering caused by premature restart of system components while display changes are still running
	- Fixed long delay for desktop icons when starting up VDI environment
	- Fixed crash of cancelled password dialog for sessions.
	- Fixed wrong color of auto-hidden taskbar (not respecting current theme).
	- Fixed empty timezone view in time-date tray app when `system.time.timezone_in_tray` is not set by showing currently applied timezone.
	- Fixed Accessibility and Time-Date tray to not cover title and navigation link with scrollable content
	- Added two new instances to `sessions.wmcommands` for tiling a local window to the left / right.
```

|  IGEL Setup  |  Parameter  |  Registry  |
| ------ | ------ | ------ |
|  User Interface > Hotkeys    |  `Tile Window to the right of the screen`        |  `sessions.wmcommands18`              |
|  User Interface > Hotkeys    |  `Tile Window to the left of the screen`        |  `sessions.wmcommands17`              |

```
	- Fixed taskbar to use available space after collapsing and expanding tray panel
	- Fixed bug where non-allowed windows raised above IAFI lock screen.
	- Fixed wrong alignment of buttons and texts in shutdown dialog for languages with long texts like Swedish.
	- Fixed wrong IAFI lock-screen in multi-monitor setups.
	- Fixed wrong alignment of dual-monitor setups after configuring displays in TC-Setup.

- **SSO**

	- Refined error message logged during sso login

- **setupd**

	- Fixed broken update of file mark when resetting a user value.

## Known Issues

- Display Settings setup page:
	 - There is no monitor info button available yet.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.
- On devices with an assigned Persona Profile, the initial download of applications associated through the Persona Profile may fail with the error "File size is zero" or "App not found". The download succeeds after a desktop reauthentication or device reboot.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.
	- Corporate identity files are not copied on the device
	- The update duration of the base_system might increase, especially on older hardware up to 2 minutes

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to “Never.”
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitor’s orientation to “Inverted” can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs
	- No support for the Screen Reader in TC Setup.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With “Taskbar auto hide” set to “Always” the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-04-29 - [12.8.1](https://app.igel.com/app/base_system/12.8.1)

```
The new BUILD 12.8.1 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:

Supported Devices  
-------------------------------------------------------------------------------
```

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)


Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1774356671    |
| Xorg X11 Server                           | 21.1.22-1igel1776231630          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.8.0

## New Features

- Added a dual-signed shim bootloader (Microsoft 2011 and 2023) to ensure Secure Boot compatibility on both legacy and newer systems as the 2011 certificates start expiring in June 2026.

- **Hardware**

	- Added prerequisite components for future Microsoft Surface Pro 10 support by integrating missing kernel modules (battery, touchscreen, hardware buttons, auto-rotation). The device is not yet officially supported.

## Security Fixes

- Fixed openvpn security issue CVE-2025-15497.
- Fixed bind9 security issues CVE-2025-13878 and CVE-2026-1519.
- Fixed openssl security issues CVE-2026-31790, CVE-2026-31789, CVE-2026-28390, CVE-2026-28389, CVE-2026-28387, CVE-2026-22796, CVE-2026-22795, CVE-2025-69421, CVE-2025-69420, CVE-2025-69419, CVE-2025-69418, CVE-2025-68160 and CVE-2025-15467.
- Fixed python-urllib3 security issues CVE-2026-21441, CVE-2025-66418 and CVE-2025-50181.
- Fixed libpng1.6 security issues CVE-2026-33636, CVE-2026-33416, CVE-2026-25646, CVE-2026-22801 and CVE-2026-22695.
- Fixed libvpx security issues CVE-2026-2447 and CVE-2026-1861.
- Fixed nss security issue CVE-2026-2781.
- Fixed gst-plugins-base1.0 security issue CVE-2026-2921.
- Fixed inetutils security issue CVE-2026-32772.
- Fixed openssh security issue CVE-2026-3497.
- Fixed opensc security issues CVE-2025-66215, CVE-2025-66038, CVE-2025-66037, CVE-2025-49010 and CVE-2025-13763.
- Fixed libinput security issues CVE-2026-35094 and CVE-2026-35093.
- Fixed gst-plugins-ugly1.0 security issues CVE-2026-2922 and CVE-2026-2920.
- Fixed libvncserver security issues CVE-2026-32854 and CVE-2026-32853.
- Fixed gst-plugins-bad1.0 security issues CVE-2026-3086, CVE-2026-3084, CVE-2026-3082, CVE-2026-3081 and CVE-2026-2923.
- Fixed gst-plugins-good1.0 security issues CVE-2026-3085 and CVE-2026-3083.
- Backported kernel changes from 6.18.18 to fix CrackArmor security issues.
- Fixed xorg-server security issues CVE-2026-34003, CVE-2026-34002, CVE-2026-34001, CVE-2026-34000 and CVE-2026-33999.

## Resolved Issues

- Fixed inability to log in after closing and reopening the laptop lid.

- **OSC Installer**

	- Fixed PXE installation failures causing unexpected shutdowns or incomplete installs.

- **IGEL Desktop**

	- Fixed open applications appearing in the application menu instead of the taskbar when no quick start applications were configured

## Known Issues

- Display Settings setup page:
	 - There is no monitor info button available yet.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- The "Always on Top" feature in the context menu does not work with full-screen-windows.
- When using Keycloak as SSO provider, cookies are not forwarded to the user session after a successful login. This may cause users to be prompted to authenticate again within a browser session
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.
	- Browser windows require two touch interactions to be moved when using client-side window decorations. The first touch does not initiate window movement, leading to inconsistent touchscreen behavior. This has been observed with Firefox, Microsoft Edge, and Chromium; other applications are unaffected.
	    - Workaround: Enable server-side window decoration in the browser application.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.
	- Applications launched via the Application Launcher may close when the launcher is closed.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to "Never."
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitor�s orientation to "Inverted" can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With "Taskbar auto hide" set to "Always" the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)

```

## 2026-04-08 - [12.8.0](https://app.igel.com/app/base_system/12.8.0)

```
The new BUILD 12.8.0 (Stable Release) for IGEL Workspace is ready.

These are the release notes published with that release:

Supported Devices  
-------------------------------------------------------------------------------
```

[> Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.7-2igel1750243685           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 25.0.0-1igel1763123370           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1.1igel1742818532          |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.4-1igel1746697619            |
| Input Driver Synaptics                    | 1.9.2-1+b2igel1742818828         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.18.6 #mainline-lxos12-g1773308600    |
| Xorg X11 Server                           | 21.1.21-1igel1764136932          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1772701866           |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.24.2-2igel1763114076           |
| WebKit2Gtk                                | 2.50.4-1~deb12u1igel1767851277   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.2.4-dfsg-1igel1763634473       |
| Virtualbox X11 Guest Utils                | 7.2.4-dfsg-1igel1763634473       |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.0

## New Features

- Added SMB printer backend support for CUPS.
- Added: In the Config Dialog / IGEL Setup, slider parameters now show display names instead of numeric values for special cases.
- Added support for Swedish and Portuguese user interface.
- Updated German, French, Spanish, Italian and Dutch translations.
- Added support for French, Spanish, Portuguese, Italian, Dutch and Swedish translations in Setup Assistant.
- Added: Enabled BTF (BPF Type Format) in the kernel to provide additional type information for security software.
- Added: Implementation of EU Directive ErP Lot 6((EU) 2023/826), including default power-management settings and a warning about increased energy consumption.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  System > Power Options > System            |  `System suspend on inactivity (battery mode)`  |  `system.power_management.system_standby.dc`  |  [After 1 min][After 2 mins][After 3 mins][After 5 mins][After 10 mins][After 15 mins][After 20 mins][After 25 mins][After 30 mins][After 45 mins][After 1 hour][After 2 hours][After 3 hours][After 4 hours][After 5 hours][After 6 hours][After 7 hours][After 8 hours][After 9 hours][After 10 hours][After 11 hours][After 12 hours][After 13 hours][After 14 hours][After 15 hours][After 16 hours][After 17 hours][After 18 hours][After 19 hours][After 20 hours][After 21 hours][After 22 hours][After 23 hours][After 24 hours][Never][Default]  |  *Default*  |
|  System > Power Options > System            |  `System suspend/shutdown on inactivity`  |  `system.power_management.system_standby.ac`  |  [After 1 min][After 2 mins][After 3 mins][After 5 mins][After 10 mins][After 15 mins][After 20 mins][After 25 mins][After 30 mins][After 45 mins][After 1 hour][After 2 hours][After 3 hours][After 4 hours][After 5 hours][After 6 hours][After 7 hours][After 8 hours][After 9 hours][After 10 hours][After 11 hours][After 12 hours][After 13 hours][After 14 hours][After 15 hours][After 16 hours][After 17 hours][After 18 hours][After 19 hours][After 20 hours][After 21 hours][After 22 hours][After 23 hours][After 24 hours][Never][Default]  |  *Default*  |

```
	 - For new installations and factory preloads, “Default” sets suspend/shutdown to 20 minutes of inactivity.
	 - Added a warning about increased energy consumption if system.power_management.system_standby.ac is not between 1 minute and 20 minutes.
- Updated Kernel to LTS version 6.18.6.
- Fixed HP BIOS Tools app compatibility with kernel lockdown. This fix applies to the following HP Thin Client models:
  - HP t540 Thin Client
  - HP t640 Thin Client
  - HP Pro t550 Thin Client
  - HP Elite t655 Thin Client
  - HP t740 Thin Client
  - HP Elite t755 Thin Client
- Disabled all SysRq key combos by default.
- Added new Registry keys for enabling each SysRq key combo.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Allow nicing of all RT tasks.`  |  `system.sysctl.sysrq.rt_task_nicing`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable all.`  |  `system.sysctl.sysrq.enable_all`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable control of console logging level.`  |  `system.sysctl.sysrq.log_level`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable control of keyboard.`  |  `system.sysctl.sysrq.keyboard_control`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable debugging dumps of processes etc.`  |  `system.sysctl.sysrq.debug_dump`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable sync command.`  |  `system.sysctl.sysrq.sync`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable remount read-only.`  |  `system.sysctl.sysrq.remount_ro`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable signalling of processes.`  |  `system.sysctl.sysrq.process_signaling`  |  bool  |  enabled / *disabled* (default)  |
|  `Allow reboot/poweroff.`  |  `system.sysctl.sysrq.reboot_poweroff`  |  bool  |  enabled / *disabled* (default)  |

```
- Added: In Setup Assistant, users can now enter an optional structure tag before onboarding with their email address.
- Added support for Hebrew keyboard layout. This is configurable on User Interface > Language setup page.
- Added base system support for the Evidian EAM Client App.
- Added TPM-based device encryption support for HP t740 and t755. (requires 12.7.6 and above; downgrades below 12.7.6 are not supported)

- **App Management**

	- Added: Automatic discovery for Distributed Peer Updates -  IGEL OS devices in the same subnet now automatically collaborate to reduce downloads from the UMS or the App Portal.
		- When a device needs to install a specific app/version, it first attempts to retrieve it from a peer device.
		- If the app/version is not yet available from one of the peers, it will be downloaded by one of the devices while the other devices wait for the operation to complete. The other devices will then coordinate and install via distributed peer update.
		- If only a single device requests an app/version, behavior remains unchanged: the device downloads directly from UMS or the App Portal.
	- To enable distributed peer updates:
		- Turn on System > Update > Distributed Peer Update Server
		- Turn on System > Update > IGEL Discovery

- **Network**

	- Added registry keys for verifying server certificate during 802.1x authentication. The following parameters are listed for wireless interfaces `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.*`. While only wireless parameters are explicitly listed, the same functionality also applies to wired interfaces using `network.interfaces.ethernet.device%.ieee8021x.*`.
		- List of strings separated by ";" to be matched against altSubjectName of the certificate presented by the authentication server, for example DNS:server.example.com
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Subject alternative matches`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.altsubject_matches`  |  string  |  empty *Default*  |

```
		- List of FQDNs separated by ";" to be matched against the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Domain match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.domain_match`  |  string  |  empty *Default*  |

```
		- List of FQDN suffixes separated by ";" to be matched against dNSName elements of the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Domain suffix match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.domain_suffix_match`  |  string  |  empty *Default*  |

```
		- Substring to be matched against the subject of the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Subject match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.subject_match`  |  string  |  empty *Default*  |

```
		- List of strings separated by ";" to be matched against altSubjectName of the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 alternative subject matches`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_altsubject_matches`  |  string  |  empty *Default*  |

```
		- List of FQDNs separated by ";" to be matched against the certificate presented by the authentication server during the inner "phase 2" authentication.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 Domain match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_domain_match`  |  string  |  empty *Default*  |

```
		- List of FQDN suffixes separated by ";" to be matched against dNSName elements of the certificate presented by the authentication server during the inner "phase 2" authentication.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 Domain suffix match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_domain_suffix_match`  |  string  |  empty *Default*  |

```
		- Substring to be matched against the subject of the certificate presented by the authentication server during the inner "phase 2" authentication.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 Subject match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_subject_match`  |  string  |  empty *Default*  |

```
	- SCEP: Added support for Kerberos authentication in SCEP NDES challenge password retrieval - by adjusting the following registry key. By default, NTLM is used. To enable Kerberos authentication, the following conditions must be met: Security->Active Directory/Kerberos must be enabled and potentially one of the Domain slots must be configured.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Authentication`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.auth`  |  [NTLM][Kerberos]  |  *NTLM*  |

```
	- SCEP:
		- Added UPN (Microsoft User Principal Name) to the range of values accepted by network.scepclient.cert%.subjectaltname_type. Previously, only 'DNS name as UPN (auto)' was available.
		- Added support for up to 4 additional subject alt names in the CSR. This is accomplished via the following added registry keys where N refers to a slot number in the range {1, 2, 3 ,4}. The slot is ignored if  network.scepclient.cert%.subjectaltnametype_otherN is none. Otherwise, the meaning is the same as for the traditional keys without _otherN in the name.
```

|  Parameter  |  Registry   |  Range      |  Value      |  Type       |
| ------ | ------ | ------ | ------ | ------ |
|  CommonName/SubjectAltName Suffix (+N)  |  network.scepclient.cert%.subjectaltname_otherN_suffix  |  [none][dot + DNS domain (auto)]  |  **  |  string  |
|  Type of CommonName/SubjectAltName (+N)  |  network.scepclient.cert%.subjectaltname_otherN_type  |  [None][IP address][DNS name][IP address (auto)][DNS name (auto)][Email address][DNS name as UPN (auto)][UPN]  |  None  |  |
|  CommonName/SubjectAltName (+N)  |  network.scepclient.cert%.subjectaltname_otherN  |  |  empty Default  |  string  |

```
	- Added support for permanently storing 802.1X authentication usernames and passwords in the IGEL keyring when credentials are left empty in Setup.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Allow Saving Credentials`  |  `network.interfaces.ethernet.device%.ieee8021x.allow_saving_credentials`  |  [never][permanent]  |  *never*  |
|  `Allow Saving Credentials`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.allow_saving_credentials`  |  [never][permanent]  |  *never*  |

```
	- Added a configuration option for disabling the igel-dconf-monitor.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Disable dconf monitor (admin and debug use only)`  |  `network.proxy.settings.sys_proxy_dconf_disable`  |  bool  |  enabled / *disabled* (default)  |

```
- **WiFi**

	- Changed: WPA2 Enterprise and WPA3 Enterprise are now grouped under a single configuration option: WPA2/WPA3 Enterprise
	- Added support for WPA3 Enterprise B192 to allow connections to WPA3 Enterprise with 192-bit mode (00-0F-AC:12 cipher suite, GCMP-256 pairwise cipher and required PMF)
```

|  IGEL Setup  |  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  Network > Wireless > Wi-Fi networks  |  `Network authentication`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.type`  |  [WPA Personal][WPA Enterprise][WPA2 Personal][WPA2/WPA3 Enterprise][WPA3 Personal][WPA3 Enterprise B192]  |  *WPA2 Personal*  |

```
- **HID**

	- Added new `Multitouch Gestures` setup page in IGEL Setup.
	    - This new page can be found in User Interface > Input > Touchscreen.
	- Added new parameters for handling different touchscreen gestures.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Input > Touchscreen  |  `3 fingers swipe down to show desktop`  |  `userinterface.touchscreen.multitouchgestures.threefingershowdesktop`  |  bool  |  enabled / *disabled* (default)  |
|  User Interface > Input > Touchscreen  |  `Enable multitouch gestures`  |  `userinterface.touchscreen.multitouchgestures.enabled`  |  bool  |  enabled / *disabled* (default)  |
|  User Interface > Input > Touchscreen  |  `2 fingers right click`  |  `userinterface.touchscreen.multitouchgestures.twofingersrightclick`  |  bool  |  enabled / *disabled* (default)  |
|  User Interface > Input > Touchscreen  |  `2 fingers scroll`  |  `userinterface.touchscreen.multitouchgestures.twofingerscroll`  |  bool  |  enabled / *disabled* (default)  |

```
	    - `2 fingers scroll` : Enables scrolling in all directions (left, right, up and down).
	    - `3 fingers swipe down to show desktop` : If the desktop is already being shown, restore all the windows.
	- Updated Elo Multi-Touch driver to version 4.5.0.11.

- **Driver**

	- Added asix_thirdparty driver to get some fibre USB ethernet adapter to work - this driver can be activated via the following registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Use thirdparty asix kernel module.`  |  `network.drivers.asix.prefer_thirdparty`  |  [Auto][Yes][No]  |  *Auto*  |

```
	- Added the ability to choose between alternative Wi-Fi drivers for Realtek 8852BU:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Use 8852bu driver instead of rtw_8852bu for WLAN.`  |  `network.drivers.realtek.use_8852bu`  |  [Auto][Yes][No]  |  *Auto*  |

```
	- Added Linux bonding driver module

- **Multimedia**

	- Added FFMPEG-based multimedia codecs, replacing the previous ones with no change in functionality.

- **Hardware**

	- Added support for LG gram Book 15UT50T Mobile Thin Client.
	- Added support for HP Thunderbolt 4 Ultra 180/280W G6 Dock.
	- Added support for HP Thunderbolt 4 100W G6 Dock.
	- Added hardware support for Lenovo M625q.
	- Added hardware support for Dell Optiplex 3000 with CPU “Intel® Pentium® Silver Processor N6005”.
	- Added support for Lenovo 13w 2-in-1 Gen 3.
	  - Added support for F1-F11 function keys.
	    - F1: mute audio.
	    - F2/F3: increase/decrease audio.
	    - F4: mute microphone.
	    - F5/F6: decrease/increase brightness.
	    - F7: display configuration; open IGEL display configuration.
	    - F8: airplane mode.
	    - F9: open settings; open IGEL setup.
	    - F10: lock screen; screen is locked if local user password is set.
	    - F11: switch windows; cycle between open windows if 'Switch focus to next window' hotkey is enabled (by default). Otherwise, don't do anything.
	- Added support for Lenovo 500w 2-in-1 Gen 5.
	  - Added support for F1-F11 function keys.
	    - F1: mute audio.
	    - F2/F3: increase/decrease audio.
	    - F4: mute microphone.
	    - F5/F6: decrease/increase brightness.
	    - F7: display configuration; open IGEL display configuration.
	    - F8: airplane mode.
	    - F9: open settings; open IGEL setup.
	    - F10: lock screen; screen is locked if local user password is set.
	    - F11: switch windows; cycle between open windows if 'Switch focus to next window' hotkey is enabled (by default). Otherwise, don't do anything.
	- Added hardware support for Lenovo 13w Yoga Gen3.
	- Added hardware support for Lenovo ThinkStation P3 Ultra SFF Gen2.
	- Added hardware support for ThinClient HP ProDesk 5 G1i
	- Added hardware support for LG Gram 14Z(D)90RU
	- Added special function key support for LG Gram 14Z(D)90RU:
	    - Fn+F2: Brightness down
	    - Fn+F3: Brightness up
	    - Fn+F5: Touchpadd on/off
	    - Fn+F6: Airplane mode on/off
	    - Fn+F7: Display configuration
	    - Fn+F8: Keyboard backlight
	    - Fn+F9: Reader mode
	    - Fn+F10: Volume off
	    - Fn+F11: Volume down
	    - Fn+F12: Volume up
	- Added support for newer Intel GPUs with the XE driver.
	Added registry key for XE DRM Intel driver
```

|  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ |
|  `Prefer XE DRM kernel driver over i915 one.`  |  `x.drivers.intel.prefer_xe`  |  bool  |  *Auto*  |  [Auto][True][False]  |
|  `Disable the loading of the xe DRM driver.`  |  `x.drivers.intel.disable_xe`  |  bool  |  enabled / *disabled* (default)  |  |

```
	- Added hardware support for Lenovo V100q
	- Added hardware support for Lenovo L13 2-in-1 Gen 6 (Intel).
	- Added special function key support for Lenovo L13 2-in-1 Gen 6 (Intel):
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added hardware support for Lenovo ThinkPad L13 Gen 6 (Intel).
	- Added special function key support for Lenovo ThinkPad L13 Gen 6 (Intel):
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added hardware support for Lenovo L14 Gen 6 (AMD).
	- Added special function key support for Lenovo L14 Gen 6 (AMD):
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added support for  Lenovo ThinkPad L16 Gen 2 (Intel).
	- Added hardware support for Lenovo ThinkStation P3 Tiny Gen 2.
	- Added hardware support for Lenovo L13 Gen 6 (AMD).
	- Added special function key support for Lenovo L13 Gen 6 (AMD):
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added hardware support for Lenovo ThinkPad L14 Gen 6 (Intel).
	- Added special function key support for Lenovo ThinkPad L14 Gen 6 (Intel):
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added special function key support for Lenovo L16 Gen2 (Intel).
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added hardware support for Lenovo ThinkCentre Neo 50q Gen 5.
	- Added special function key support for Lenovo L16 Gen 2 (AMD).
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added hardware support for Lenovo ThinkPad T14 Gen 6 (AMD).
	  - Added special function key support for Lenovo T14 Gen6 (AMD).
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added support for special function keys on LG gram 14ZT90R, 15ZT90R, and 17ZT90R.
	    - Fn+F1: Setup
	    - Fn+F2: Brightness down
	    - Fn+F3: Brightness up
	    - Fn+F4: Screenlock
	    - Fn+F5: Toggle touchpad on/off
	    - Fn+F6: Airplane mode
	    - Fn+F7: Display configuration
	    - Fn+F8: Keyboard backlight
	    - Fn+F9: Reader mode
	    - Fn+F10: Volume mute
	    - Fn+F11: Volume down
	    - Fn+F12: Volume up
	- Added hardware support for Esterline Medigenic keyboard.
	- Added support for some special keys on Lenovo K14 Gen 1.
	    - F9: Setup
	    - PrtSc: Screenshot
	- Added version 0.10 of the adsecgen3 kernel module.
	- Added hardware support for LG 24CR660 and LG 24CR661.
	- Added support for LG FHD Business Monitor 24BA850-B
	- Added Quectel EM160R-GL WWAN and Quectel RM520N-GL WWAN support for Lenovo T14 Gen 6 (AMD).
	- Added hardware support for Lenovo V105q.

- **Remote Management**

	- Added backup and restore VM command support for the IGEL Managed Hypervisor (IMH) app.
	- Added support for the `UMS-as-CA-Proxy` feature enabling TLS certificate enrollment via UMS from an external CA instance. Certificates are configured in the IGEL Setup at `Security > Certificates`.
```

|  IGEL Setup  |  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ | ------ |
|  Security > Certificates > Certificate     |  `Show notifications to the user`  |  `system.security.certs.show_user_notifications`  |  bool  |  true  |
|  Security > Certificates > Certificate     |  `Friendly Name`        |  `system.security.certs.cert%.friendly_name`              |  string                            |  `Device certificate`  |
|  Security > Certificates > Certificate     |  `Autocomplete Common Name`  |  `system.security.certs.cert%.subject.auto_cn`  |  string  |  [hostname (default)][unitid][off]  |
|  Security > Certificates > Certificate     |  `Common Name`  |  `system.security.certs.cert%.subject.cn`  |  string  |   |
|  Security > Certificates > Certificate     |  `Organizational Unit`  |  `system.security.certs.cert%.subject.ou`  |  string  |   |
|  Security > Certificates > Certificate     |  `Organization`  |  `system.security.certs.cert%.subject.org`  |  string  |   |
|  Security > Certificates > Certificate     |  `Locality`  |  `system.security.certs.cert%.subject.locality`  |  string  |   |
|  Security > Certificates > Certificate     |  `State`  |  `system.security.certs.cert%.subject.state`  |  string  |   |
|  Security > Certificates > Certificate     |  `Country`  |  `system.security.certs.cert%.subject.country`  |  string  |   |
|  Security > Certificates > Certificate     |  `Email Address`  |  `system.security.certs.cert%.subject.email`  |  string  |   |
|  Security > Certificates > Certificate     |  `Autocomplete Hostname`  |  `system.security.certs.cert%.subjaltname.auto_hostname`  |  bool  |  true  |
|  Security > Certificates > Certificate     |  `Hostname`  |  `system.security.certs.cert%.subjaltname.hostname`  |  string  |   |
|  Security > Certificates > Certificate     |  `Autocomplete IP Address`  |  `system.security.certs.cert%.subjaltname.auto_ip`  |  bool  |  false  |
|  Security > Certificates > Certificate     |  `IP Address`  |  `system.security.certs.cert%.subjaltname.ip`  |  string  |   |
|  Security > Certificates > Certificate     |  `Email`  |  `system.security.certs.cert%.subjaltname.email`  |  string  |   |
|  Security > Certificates > Certificate     |  `URI`  |  `system.security.certs.cert%.subjaltname.uri`  |  string  |   |
|  Security > Certificates > Certificate     |  `Key Type`  |  `system.security.certs.cert%.key.type`  |  string  |  [rsa_2048][rsa_3072][rsa_4096 (default)][rsa_8192][ecdsa_ed25519][ec_brainpoolP256r1][ec_brainpoolP384r1][ec_brainpoolP512r1][ec_prime256v1][ec_secp256k1][ec_secp384r1][ec_secp521r1]  |
|  Security > Certificates > Certificate     |  `Key Password`  |  `system.security.certs.cert%.key.crypt_password`  |  string  |   |
|  Security > Certificates > Certificate     |  `Enrollment Protocol`  |  `system.security.certs.cert%.enrollment.proto`  |  string  |  [igelums]  |
|  Security > Certificates > Certificate     |  `Automatic Renewal`  |  `system.security.certs.cert%.enrollment.auto_renewal`  |  bool  |  true  |
|  Security > Certificates > Certificate     |  `Units of renewal period`  |  `system.security.certs.cert%.enrollment.renewal_period_units`  |  string  |  [percent (default)][days]  |
|  Security > Certificates > Certificate     |  `Renewal Period in Percent`  |  `system.security.certs.cert%.enrollment.renewal_period`  |  integer  |  20  |
|  Security > Certificates > Certificate     |  `Renewal Period in Days`  |  `system.security.certs.cert%.enrollment.renewal_period_days`  |  integer  |  30  |

```
	- Added new DHCP options for igelrmserver-port, igelrmserver-auth and igelrmserver-ca-hash.
	- Added a parameter for dumping of settings data into the debugging protocol dump.
```

|  Parameter       |  Registry        |  Value           |
| ------ | ------ | ------ |
|  `include vlist in protocol dump`  |  `debug.remotemanager.dump_vlist`                  |  enabled / **disabled** (default)    |

```
	- Added a cache for assigned configuration objects (such as files, settings, and applications) pushed from the UMS to the device. Cached objects are installed at the end of the boot process; if the device is already running, they are installed immediately. Objects are retained in the cache until they are successfully applied or installed on the device. This enables automatic retries of the apply or installation process when the device’s network connectivity changes.
	- Added a downgrade lock of the base_system to a version older than 12.7.2 if the device lacks a valid Workspace Edition license.
	- Added automatic retry of app installation for UMS-assigned apps when network connectivity changes.
	- Changed: Certificates in DER format are now also removed when they are no longer assigned via UMS.
	- Fixed: Excluding of parameters while applying remote settings.
	- Added: The DNS entry `igelrmserver` is now used only during registration or as a fallback if no UMS addresses are configured or if explicitly enabled via `system.remotemanager.igelrmserver.as_fallback`.
	- Added additional remote management status information to the device information bundle for support.

- **Accessibility**

	- Added a setup parameter to adjust the mouse pointer size:
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Mouse  |  `Mouse pointer size`  |  `windowmanager.a11y.mouse.pointersize`  |  integer  |  24 *Default*  |

```
	- Added color filters for visually impaired users to adjust colors across the entire desktop.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Color Filter  |  `Color filter strength`  |  `windowmanager.a11y.filterstrength`  |  integer  |  100 *Default*  |  [Protanopia][Protanopia High Contrast][Deuteranopia][Deuteranopia High Contrast][Tritanopia][Monochrome][Monochrome inverted][Invert Colors]  |
|  User Interface > Accessibility > Color Filter  |  `Use color filter`  |  `windowmanager.a11y.usecolorfilter`  |  bool  |  enabled / *disabled* (default)  |  |
|  User Interface > Accessibility > Color Filter  |  `Color filter mode`  |  `windowmanager.a11y.filtermode`  |  |  *Protanopia*  |  [Protanopia][Protanopia High Contrast][Deuteranopia][Deuteranopia High Contrast][Tritanopia][Monochrome][Monochrome inverted][Invert Colors]  |

```
	- Added high-contrast themes to the theme configuration parameter:
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |  Note       |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Themes  |  `User Interface Theme`  |  `userinterface.ui_theme.gtk_theme`  |  string  |  *Color* (Default) / Dark / Light / Custom / HighContrast / HighContrastInverted  |  New values: "HighContrast" and "HighContrastInverted"  |

```
	  > The parameter "Base color of the UI theme" is changed automatically when the theme is changed in Setup. That parameter can be changed by the Setup user afterwards to any other color.
	  > The automatic changes are: "Light"/"Dark" -> "#999999", "Color"/"Custom" -> "#004F68", "HighContrast" -> "#000000", "HighContrastInverted" -> "#FFFFFF"
	- Added `Repeat Keys` accessibility option for the keyboard:
	  - Repeats input while the key is being held down.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Keyboard Sensitivity  |  `Repeat keys`  |  `windowmanager.a11y.keyboard.repeatkeys`  |  bool  |  *enabled* (default) / disabled  |

```
	- Added `Sticky Keys` accessibility option for the keyboard:
	  - Modifier keys can be pressed in succession instead of having to be held down at the same time.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Keyboard Sensitivity   |  `Sticky keys`  |  `windowmanager.a11y.keyboard.stickykeys`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added `Slow Keys` accessibility option for the keyboard:
	  - Keys have to be held down for some time before input is registered.
	  - The delay can be set in milliseconds with Slow keys input delay.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Keyboard Sensitivity   |  `Slow keys input delay`  |  `windowmanager.a11y.keyboard.slowkeysinputdelay`  |  integer  |  300 *Default*  |
|  User Interface > Accessibility > Keyboard Sensitivity   |  `Slow keys`  |  `windowmanager.a11y.keyboard.slowkeys`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added `Bounce Keys` accessibility option for the keyboard:
	  - Filters out duplicate presses of the same key.
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Keyboard Sensitivity   |  `Bounce keys`  |  `windowmanager.a11y.keyboard.bouncekeys`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added “Use numpad keys to move the mouse cursor” accessibility option:
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Accessibility > Keyboard Mouse  |  `Use numpad to move mouse`  |  `windowmanager.a11y.keyboard.usekeyboardmouse`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added an accessibility tray app for configuring accessibility settings. Parameter to enable or disable the tray icon:
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Screenlock / Screensaver > Taskbar  |  `Show accessibility tray icon on lockscreen`  |  `userinterface.system_tray.a11y.lockscreen`  |  bool  |  *enabled* (default) / disabled  |
|  User Interface > Desktop > Taskbar Items  |  `Show accessibility tray icon on desktop`  |  `userinterface.system_tray.a11y.desktop`  |  bool  |  *enabled* (default) / disabled  |

```
	- Added the Screen Magnifier accessibility feature.

- **IGEL Desktop**

	- Replaced the xfwm4 window manager with Mutter.
	- Removed: The following parameters were removed as they became obsolete with the introduction of the new window manager:
	    - windowmanager.defaulttheme.canchangeaccels
	    - windowmanager.defaulttheme.desktop_menu
	    - windowmanager.defaulttheme.desktopiconstyle
	    - windowmanager.defaulttheme.keytheme
	    - windowmanager.defaulttheme.toolbarstyle
	    - windowmanager.defaulttheme.menus.control%
	    - windowmanager.defaulttheme.menus.icon%
	    - windowmanager.defaulttheme.menus.taskbar%
	    - windowmanager.menus.control.*
	    - windowmanager.menus.icon.*
	    - windowmanager.menus.taskbar.*
	    - windowmanager.tweaks.avoid_focus_loss
	    - windowmanager.tweaks.dont_focus_transient_ica_windows
	    - windowmanager.tweaks.dont_reparent_ica_seamless_windows
	    - windowmanager.tweaks.dont_set_legacy_fullscreen_property
	    - windowmanager.tweaks.expose_wfica_seamless_with_compositor
	    - windowmanager.tweaks.follow_original_position
	    - windowmanager.tweaks.mode
	    - windowmanager.tweaks.move_ica_auth
	    - windowmanager.tweaks.prevent_tooltips_in_taskbar
	    - windowmanager.tweaks.restore_maximized_from_fullscreen
	    - windowmanager.tweaks.set_focus_properties_before_xsetinputfocus
	    - windowmanager.tweaks.skip_fullscreen_wm_normal_hints
	    - windowmanager.tweaks.skip_nameless_ica_windows
	    - windowmanager.tweaks.suppress_wfica_window_in_seamless_session
	    - windowmanager.tweaks.unframe_reparented_windows
	    - windowmanager.tweaks.verbose
	    - windowmanager.tweaks.wfica_ignore_focus_hints
	    - windowmanager.tweaks.wfica_repaint_trigger
	    - windowmanager.vanilla
	    - windowmanager.wm%.variables.battery_indicator.display_power
	    - windowmanager.wm%.variables.focushint
	    - windowmanager.wm%.variables.igelicaallowminimize
	    - windowmanager.wm%.variables.ica_repaint_rate
	    - windowmanager.wm%.variables.opaquemove
	    - windowmanager.wm%.variables.opaqueresize
	    - windowmanager.wm%.variables.preventfocusstealing
	    - windowmanager.wm%.variables.snapborder
	    - windowmanager.wm%.variables.snapwidth
	    - windowmanager.wm%.variables.snapwindows
	    - windowmanager.wm%.variables.startmenu.menu_color
	    - windowmanager.wm%.variables.startmenu.menu_opacity
	    - windowmanager.wm%.variables.systray_icon_size
	    - windowmanager.wm%.variables.taskbaropacity.enter
	    - windowmanager.wm%.variables.taskbaropacity.leave
	    - windowmanager.wm%.variables.titlealign
	    - windowmanager.wm%.variables.tooltipsize
	    - windowmanager.wm0.enabled
	- The following parameters are currently deactivated because the related features are not yet functional. They will be re-enabled in a future version of IGEL OS:
	    - windowmanager.defaulttheme.desktopbrightness
	    - windowmanager.wm%.variables.battery_indicator.display_multi_battery
	    - windowmanager.wm%.variables.focusonmap
	    - windowmanager.wm%.variables.pagingsizex
	    - windowmanager.wm%.variables.pagingsizey
	    - windowmanager.wm%.variables.placement_ratio
	    - windowmanager.wm%.variables.usepager
	    - windowmanager.wm%.variables.wrapresistance
	    - windowmanager.wm%.variables.wrapwindows
	    - windowmanager.wm%.variables.wrapworkspaces
	- Re-added compositing support (enabled by default).
	- Added registry parameter to enable alphanumerical sorting of desktop icons.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Sort Desktop icons`  |  `windowmanager.defaulttheme.icon_sort`  |  [Default][Alphanumeric]  |  *Default*  |

```
	- Removed the following parameter as it did not meet accessibility requirements. A new expander has been introduced to collapse or expand tray items.
```

|  IGEL Setup  |  Parameter   |  Registry    |  Type        |  Value       |  Note        |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  User Interface > Desktop > Taskbar        |  `Number of rows/columns in taskbar`        |  `windowmanager.wm0.variables.taskbarrows`              |  integer                            |  [*-1*][1][2][3][4][5][6]  |  Parameter no longer available.  |

```
	- Removed the `Reverse Gradient` parameter as it is no longer needed. Inversion can be achieved by swapping colors.
```

|  Parameter    |  Registry     |  Type         |  Value        |  Note         |
| ------ | ------ | ------ | ------ | ------ |
|  `Reverse Gradient`                   |  `windowmanager.wm0.variables.taskbargradient.inverted`  |  bool                                         |  *false*/true                               |  Parameter no longer available.                   |

```
	- Removed the “Drag and Drop” option as it is currently not implemented:
```

|  Parameter    |  Registry     |  Note         |
| ------ | ------ | ------ |
|  `Sorting order in window button bar`                   |  `windowmanager.wm0.variables.tasklist_sort_order`  |  Range adjusted - removed "Drag and Drop".                   |

```
	- Removed the following parameter as it did not meet accessibility requirements. When space is insufficient in the taskbar button bar, a pop-up menu displays the remaining items.
```

|  Parameter   |  Registry    |  Type        |  Value       |  Note        |
| ------ | ------ | ------ | ------ | ------ |
|  `Maximum number of rows/columns in window button bar`  |  `windowmanager.wm0.variables.tasklist_max_rows`              |  integer                            |  [*-1*][1][2][3]  |  Parameter no longer available.  |

```
	- Removed the following parameter as it is no longer needed. System tray icons now scale automatically with the taskbar size.
```

|  Parameter   |  Registry    |  Type        |  Value       |  Note        |
| ------ | ------ | ------ | ------ | ------ |
|  `Size of icons in system tray`        |  `windowmanager.wm0.variables.systray_icon_size`              |  editable                            |  [-1][*25*][40][60]  |  Parameter no longer available.  |

```
	- Added the ability to display applications in the Start menu in either grid or list view.
```

|  IGEL Setup  |  Parameter    |  Registry     |  Type         |  Value        |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Desktop > Start Menu       |  `Layout`                   |  `windowmanager.wm0.variables.startmenu.view_type`  |  integer                                         |  [*1*][2]                               |

```
	    > Allows changing the default view when opening the Start menu.
	- Added more information in Keyboard-Layout tray application:
	  - Activated global shortcuts
	  - Activated shortcut for specific keyboard layouts
	  - Enabled dead-keys
	- Added tray icon support for OpenConnect VPN App.
	- Added the ability to configure the taskbar clock format via the Time & Date tray application.
	  - Possible formats:  24-hour, 12-hour, or 12-hour without AM/PM suffix.
	- Added the ability to toggle the display of seconds in the taskbar clock via the Time & Date tray application.
	- Added support for display profiles. Different configurations of a monitor are stored / retrieved when used in different environments.
	- Removed the following parameter as setting keyboard shortcuts via CSS is obsolete and not supported by the new window manager.
```

|  Parameter    |  Registry     |  Note         |
| ------ | ------ | ------ |
|  `Key Theme`                   |  `windowmanager.defaulttheme.keytheme`  |  Parameter no longer available.                   |

```
	- Removed the already deactivated parameter as it was unused and obsolete.
```

|  Parameter    |  Registry     |  Note         |
| ------ | ------ | ------ |
|  `Hotkey Config`                   |                                      |  Parameter no longer available.                   |

```
	- Removed the following parameter as it is obsolete and no longer used by GTK applications.
```

|  Parameter    |  Registry     |  Note         |
| ------ | ------ | ------ |
|  `Toolbar Style`                   |  `windowmanager.defaulttheme.toolbarstyle`  |  Parameter no longer available.                   |

```
	- Changed the parameter value and the behavior for the placement of new windows.
```

|  Parameter  |  Registry   |  Type       |  Range      |
| ------ | ------ | ------ | ------ |
|  `Preferred placement`                                              |  `windowmanager.wm%.variables.placement_mode`  |  string                                                                           |  [center (default)][default]   |

```
	    > The range value “mouse” was changed to “default” to reflect the new behavior.
	    > By default, new windows open in the center of the screen.
	    > With the new “default” value, the underlying window manager’s placement logic is used. The previous behavior of opening windows at the mouse cursor is no longer supported.
	- Deactivated the parameter for placement ratio, as it is no longer supported.
```

|  Parameter  |  Registry   |  Type       |  Range      |
| ------ | ------ | ------ | ------ |
|  `Maximum window size for which the preferred placement should apply.`                                              |  `windowmanager.wm%.variables.placement_ratio`  |  string                                                                           |  [0%][10%][20% (default)][30%][40%][50%][60%][70%][80%][90%][100%]   |

```
	- Removed snapping parameters and replaced them with new behavior: windows can now be snapped to other windows or screen edges by holding the Shift key while dragging.
```

|  Parameter  |  Registry   |
| ------ | ------ |
|  `Window - Screen Edge Snap Area`                               |  `windowmanager.wm%.variables.snapwidth`  |
|  `Snap windows to other windows`                                              |  `windowmanager.wm%.variables.snaptowindows`  |
|  `Snap windows to screen border`                                              |  `windowmanager.wm%.variables.snaptoborder`  |

```
	- Added double-click actions on the title bar with the following options: shade, maximize-horizontally, maximize-vertically, lower, and menu.
```

|  Parameter  |  Registry   |  Type       |  Range      |
| ------ | ------ | ------ | ------ |
|  `Double-click action`                                              |  `windowmanager.wm%.variables.dblclickaction`  |  string                                                                           |  [maximize (default)][hide][none][shade][maximize-horizontally][maximize-vertically][lower][menu]   |

```
	- Removed the parameter for title alignment, as this is no longer supported: window titles are now always centered.
```

|  Parameter    |  Registry     |  Type         |  Note         |
| ------ | ------ | ------ | ------ |
|  `Title Alignment`                   |  `windowmanager.wm%.variables.titlealign`  |  string                                         |  Parameter no longer available.                   |

```
	- Removed parameters for opaque resizing and moving, as these are no longer supported.
```

|  Parameter    |  Registry     |  Type         |  Note         |
| ------ | ------ | ------ | ------ |
|  `OpaqueMove`                   |  `windowmanager.wm%.variables.opaquemove`  |  boolean                                         |  Parameter no longer available.                   |
|  `OpaqueResize`                   |  `windowmanager.wm%.variables.opaqueresize`  |  boolean                                         |  Parameter no longer available.                   |

```
	- Changed desktop-related environment variables to fixed values:
	    - XDG_CURRENT_DESKTOP:  "GNOME"
	    - XDG_SESSION_DESKTOP: "gnome"
	    - DESKTOP_SESSION: "gnome"
	- Added ability to lock down the file chooser to its initial startup folder. When the registry key userinterface.gtk.filechooser.lock_to_startup_folder is enabled, users can no longer browse the filesystem using the path bar or side panel buttons in the file chooser.
```

|  Parameter       |  Registry        |  Value           |
| ------ | ------ | ------ |
|  `Access only to initial folder`  |  `userinterface.gtk.filechooser.lock_to_startup_folder`  |  enabled / **disabled** (default)   |

```
	- Fixed Wi-Fi tray app behavior to improve usability during network scans by preventing the network list from constantly changing order.

- **Mobile Broadband**

	- Added WWAN FCC unlocking support with the Quectel EM061K-GL WWAN module on the following devices: Lenovo ThinkPad T14 Gen 5 Intel/AMD, Lenovo ThinkPad L13 2-in-1 Gen 6, Lenovo ThinkPad L13 Gen 6, Lenovo ThinkPad L16 Gen 2 Intel/AMD and Lenovo ThinkPad L14 Gen 6 Intel/AMD.
	- Added WWAN FCC unlocking support for the Quectel EM160R-GL WWAN module on the following devices: Lenovo ThinkPad L14 Gen 6 Intel/AMD.
	- Added SAR configuration support for the Quectel EM061K-GL WWAN module on the following devices: Lenovo ThinkPad L13 Gen 6 Intel/AMD.

- **SSO**

	- Added: The SSO autologin attempts are now set by the auth.login.autologin.attempts parameter.
	- Added support for configurable SSO redirect URIs. While the default remains `http://localhost/callback`, using `http://127.0.0.1/callback` is now recommended. Ensure the configured value matches the redirect URI in your Identity Provider (IdP).
```

|  IGEL Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  Security > Logon > Single Sign-On  |  `Redirect URI`  |  `auth.cloudidp.redirect_uri`  |  string  |  http://localhost/callback *Default*  |

```

## Security Fixes

- Fixed atop security issue CVE-2025-31160.
- Fixed webkit2gtk security issues CVE-2025-66287, CVE-2025-43541, CVE-2025-43536, CVE-2025-43535, CVE-2025-43531, CVE-2025-43529, CVE-2025-43501, CVE-2025-43480, CVE-2025-43458, CVE-2025-43443, CVE-2025-43440, CVE-2025-43434, CVE-2025-43432, CVE-2025-43431, CVE-2025-43430, CVE-2025-43429, CVE-2025-43427, CVE-2025-43425, CVE-2025-43421, CVE-2025-43419, CVE-2025-43392, CVE-2025-43343, CVE-2025-14174, CVE-2025-13947, CVE-2025-13502, CVE-2023-43000, CVE-2025-31257, CVE-2025-31215, CVE-2025-31206, CVE-2025-31205, CVE-2025-31204, CVE-2025-24223, CVE-2023-42970, CVE-2023-42875, CVE-2024-44192, CVE-2024-54467, CVE-2025-24201, CVE-2024-54551, CVE-2025-24208, CVE-2025-24209, CVE-2025-24213, CVE-2025-24216, CVE-2025-24264 and CVE-2025-30427.
- Fixed openssh security issue CVE-2025-32728.
- Fixed openvpn security issue CVE-2025-2704.
- Fixed ghostscript security issues CVE-2025-27836, CVE-2025-27835, CVE-2025-27834, CVE-2025-27833, CVE-2025-27832, CVE-2025-27831 and CVE-2025-27830.
- Fixed xz-utils security issue CVE-2025-31115.
- Fixed perl security issue CVE-2024-56406.
- Fixed qt6-base security issues CVE-2023-51714, CVE-2023-37369 and CVE-2023-34410.
- Fixed libxslt security issues CVE-2025-24855 and CVE-2024-55549.
- Fixed qt6-base security issue CVE-2025-3512.
- Fixed libsoup2.4 security issue CVE-2025-32911.
- Fixed libsoup3 security issue CVE-2025-32911.
- Updated nvidia-graphic-drivers to version 535.247.01.
- Fixed xorg-server security issues CVE-2025-49176, CVE-2025-49180, CVE-2025-49179, CVE-2025-49178, CVE-2025-49177, CVE-2025-49176, CVE-2025-49175 andCVE-2022-49737.
- Fixed glibc security issue CVE-2025-4802.
- Fixed shadow security issues CVE-2023-4641 and CVE-2023-29383.
- Fixed open-vm-tools security issues CVE-2025-41244 and CVE-2025-22247.
- Fixed network-manager security issue CVE-2024-6501.
- Fixed virtualbox security issues CVE-2025-30725, CVE-2025-30719, CVE-2025-30712, CVE-2025-21571, CVE-2025-21533, CVE-2024-21273, CVE-2024-21263, CVE-2024-21259, CVE-2024-21253 and CVE-2024-21248.
- Fixed gcc-12 security issue CVE-2023-4039.
- Fixed abseil security issue CVE-2025-0838.
- Fixed libcap2 security issue CVE-2025-1390.
- Fixed poppler security issues CVE-2025-32365, CVE-2025-32364, CVE-2024-56378 and CVE-2023-34872.
- Fixed python3.11 security issues CVE-2025-1795 and CVE-2025-0938.
- Fixed openssl security issue CVE-2024-13176.
- Fixed net-tools security issue CVE-2025-46836.
- Fixed systemd security issue CVE-2025-4598.
- Fixed libavif security issues CVE-2025-48175 and CVE-2025-48174.
- Fixed wpewebkit security issues CVE-2025-66287, CVE-2025-43541, CVE-2025-43536, CVE-2025-43535, CVE-2025-43531, CVE-2025-43529, CVE-2025-43501, CVE-2025-43480, CVE-2025-43458, CVE-2025-43443, CVE-2025-43440, CVE-2025-43434, CVE-2025-43432, CVE-2025-43431, CVE-2025-43430, CVE-2025-43429, CVE-2025-43427, CVE-2025-43425, CVE-2025-43421, CVE-2025-43419, CVE-2025-43392, CVE-2025-14174, CVE-2025-13947, CVE-2025-13502, CVE-2023-43000, CVE-2025-31257, CVE-2025-31215, CVE-2025-31206, CVE-2025-31205, CVE-2025-31204, CVE-2025-24223, CVE-2023-42970 and CVE-2023-42875.
- Fixed libblockdev security issue CVE-2025-6019.
- Fixed gdk-pixbuf security issues CVE-2025-7345 and CVE-2025-6199.
- Fixed gst-plugins-bad1.0 security issue CVE-2025-6663.
- Fixed qtbase-opensource-src security issue CVE-2025-5455.
- Fixed icu security issue CVE-2025-5222.
- Fixed jpeg-xl security issues CVE-2024-11498, CVE-2024-11403, CVE-2023-35790 and CVE-2023-0645.
- Fixed libxml2 security issues CVE-2025-9714, CVE-2025-7425, CVE-2025-32415, CVE-2025-32414, CVE-2025-27113, CVE-2025-24928, CVE-2024-56171, CVE-2024-34459, CVE-2024-25062, CVE-2023-45322, CVE-2023-39615 and CVE-2022-49043.
- Fixed pam security issue CVE-2025-6020.
- Fixed libarchive security issue CVE-2025-60753.
- Fixed qtdeclarative-opensource-src security issue CVE-2025-12385.
- Fixed openvpn security issues CVE-2025-13086 and CVE-2025-12106.
- Fixed cups-filters security issues CVE-2025-64524, CVE-2025-64503 and CVE-2025-57812.
- Fixed samba security issues CVE-2018-14628, CVE-2025-10230 and CVE-2025-9640.
- Fixed libpng1.6 security issues CVE-2025-66293, CVE-2025-65018, CVE-2025-64720, CVE-2025-64506 and CVE-2025-64505.
- Fixed net-snmp security issue CVE-2025-68615.
- Fixed libsodium security issue CVE-2025-69277.
- Fixed libssh security issues CVE-2025-8277, CVE-2025-8114, CVE-2025-5987, CVE-2025-5372, CVE-2025-5351, CVE-2025-5318, CVE-2025-4878 and CVE-2025-4877.
- Fixed gnupg2 security issue CVE-2025-68973.
- Fixed rsync security issue CVE-2025-10158.
- Fixed qemu security issue CVE-2025-11234.
- Fixed ISN 2025-24: Command Execution in IGEL OS.
- Fixed glibc security issue CVE-2025-4802.
- Fixed udisks2 security issue CVE-2025-8067.
- Fixed ffmpeg security issues CVE-2025-22919, CVE-2025-0518, CVE-2024-35368, CVE-2024-35367, CVE-2024-31582, CVE-2023-6605, CVE-2023-6604, CVE-2023-6602, CVE-2023-50008, CVE-2023-50007 and CVE-2023-49502.
- Fixed libxml2 security issues CVE-2025-7425, CVE-2025-6170, CVE-2025-6021, CVE-2025-49796 and CVE-2025-49794.
- Fixed libxslt security issues CVE-2025-7424 and CVE-2023-40403.
- Fixed wpa security issue CVE-2022-37660.
- Fixed glibc security issue CVE-2025-8058.
- Fixed libsoup3 security issues CVE-2025-8058, CVE-2024-52531, CVE-2024-52532, CVE-2025-32051, CVE-2025-32052, CVE-2025-32053, CVE-2025-32050, CVE-2025-2784, CVE-2025-2784, CVE-2024-52531, CVE-2024-52532, CVE-2024-52531, CVE-2024-52530, CVE-2025-32909, CVE-2025-32910, CVE-2025-32911, CVE-2025-32913, CVE-2025-46420, CVE-2025-32910, CVE-2025-32912, CVE-2025-32906 and CVE-2025-46421.
- Fixed setuptools security issue CVE-2025-47273.
- Fixed libarchive security issues CVE-2025-5917, CVE-2025-5916, CVE-2025-5915 and CVE-2025-5914.
- Fixed cjson security issues CVE-2025-57052, CVE-2023-53154 and CVE-2023-26819.
- Fixed curl security issue CVE-2023-27534.
- Fixed expat security issues CVE-2024-8176, CVE-2024-50602 and CVE-2023-52425.
- Fixed iperf3 security issues CVE-2025-54350 and CVE-2025-54349.
- Fixed jq security issue CVE-2025-48060.
- Fixed openjpeg2 security issue CVE-2025-50952.
- Fixed perl security issues CVE-2025-40909 and CVE-2023-31484.
- Fixed libsndfile security issues CVE-2024-50612 and CVE-2022-33065.
- Fixed sqlite3 security issue CVE-2025-6965.
- Fixed python-zipp security issue CVE-2024-5569.
- Fixed cups security issues CVE-2025-58364 and CVE-2025-58060.
- Fixed webkit2gtk security issues CVE-2025-6558, CVE-2025-43368, CVE-2025-43356, CVE-2025-43342, CVE-2025-43272, CVE-2025-43265, CVE-2025-43240, CVE-2025-43228, CVE-2025-43227, CVE-2025-43216, CVE-2025-43212, CVE-2025-43211, CVE-2025-31278, CVE-2025-31273, CVE-2025-31257, CVE-2025-31215, CVE-2025-31206, CVE-2025-31205, CVE-2025-31204, CVE-2025-24223, CVE-2025-24189, CVE-2023-42970 and CVE-2023-42875.
- Fixed openssl security issues CVE-2025-9232 and CVE-2025-9230.
- Fixed lock screen behavior that exposed the desktop during display/resolution changes and system events (shutdown, reboot, suspend, logoff) when initiated from the lock screen.
- Fixed boot code to prevent unauthenticated root access via boot parameters.
- Fixed libarchive security issues CVE-2025-5917, CVE-2025-5916, CVE-2025-5915, CVE-2025-5914, CVE-2025-1632, CVE-2024-26256 and CVE-2024-20696.
- Updated Kernel to LTS version 6.18.6.
- Fixed webkit2gtk security issue CVE-2025-43343.
- Fixed wpewebkit security issues CVE-2025-6558, CVE-2025-43265, CVE-2025-43240, CVE-2025-43228, CVE-2025-43227, CVE-2025-43216, CVE-2025-43212, CVE-2025-43211, CVE-2025-31278, CVE-2025-31273 and CVE-2025-24189.
- Fixed openssl security issues CVE-2026-22796, CVE-2026-22795, CVE-2025-69421, CVE-2025-69420, CVE-2025-69419, CVE-2025-69418, CVE-2025-68160 and CVE-2025-15467.
- Fixed libvpx security issues CVE-2026-2447 and CVE-2026-1861.
- Fixed inetutils security issue CVE-2026-24061.
- Fixed security issues in reset to defaults handling: removed terminal key/reset-to-defaults key handling that allowed resetting an endpoint to factory defaults without requiring the administrator password, and removed the outdated load_usbconfig hook.
- Fixed inetutils security issues CVE-2026-32746, CVE-2026-28372, CVE-2026-24061 and CVE-2023-40303.

- **Network**

	- Fixed ppp security issue CVE-2024-58250.

- **WiFi**

	- Fixed a critical issue in the regulatory domain configuration, preventing potential privilege escalation and incorrect log entries.

## Resolved Issues

- Fixed ghostscript font substitution of Microsoft web fonts like Arial.
- Fixed: When the system is configured as a Wake-on-LAN proxy, shutdown, reboot, or suspend operations are now properly inhibited. A warning notification is displayed to inform users that the system must remain running permanently.
- Fixed an issue where the cursor remains visible even with 'Hide Cursor' enabled.
- Old EFI entries referencing windows will be ignored in case the \EFI\Windows folder does no longer exist on the referenced partition.
- Fixed an intermittent issue that occasionally disabled remote logging.
- Fixed a race condition in the notification system that caused high CPU usage.
- Improved mouse acceleration configuration
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable mouse acceleration (only for new accel variant)`  |  `userinterface.mouse.enable_acceleration`  |  bool  |  *enabled* (default) / disabled  |
|  `Use new mouse accel variant`  |  `userinterface.mouse.use_new_accel_variant`  |  bool  |  enabled / *disabled* (default)  |

```
- Fixed /wfs instabilities:
  - Fixed folder could be incorrectly replaced by a file.
  - Fixed /wfs/rfkill folder was not created properly.
- Fixed an issue where users were unnecessarily prompted to enter a device encryption password.
- Adapt logrotate.d to ownership of the files in /var/log/
- Fixed: The time stamps in the log files in /var/log/igel/ are now in UTC as specified.
- Fixed: Touchpad re-enabled itself despite being deactivated in the settings.
- Fixed an issue where the PATH environment variable for applications was not correctly set when an administrator password was configured.
- Fixed application launcher in restart mode. It no longer starts additional instances when configuration changes occur.
- Fixed an issue where the parameter system.power_management.system_standby.dc had no effect.
  - Added the corresponding setting to IGEL Setup under System > Power Options > Battery.
  - Added a warning about increased energy consumption if the value is set outside the range of 1 to 20 minutes.
- Fixed creation of /etc/machine-id, which is needed for systemd timers using FixedRandomDelay. This fix resolves an issue where custom cronJob/systemd timers triggered with identical delays accross multiple IGEL OS endpoints. Timers now behave as expected with randomized delays per device.
- Fixed focus behavior on the user field when AD login is configured. If the password is entered first while the user field is empty, pressing Enter now correctly shifts focus to the user field instead of starting the authentication process.
- Fixed out of range issue for NEC EA223WM monitors.
- Fixed Japanese text rendering to prefer the Noto CJK font family.
- Fixed hardware clock handling: in dual-boot IGEL/Windows setups, the RTC is automatically interpreted as local time and updated when the Chrony service stops. In non-dual-boot setups, it is interpreted as UTC.
- Re-enabled log rotation
- Fixed broken theme icons.
- Fixed issue where "Lid close action" = "Turn off display" causes external screen to turn off only when internal screen is disabled before lid is closed
- The shortcut key combinations CTRL + ALT + Numpad (+) and CTRL + ALT + Numpad (−) are now correctly recognized within Remote Desktop sessions.
- Fixed: Issue where not all resolutions worked with HP G series devices and some HDMI monitors. (Set following registry key x.drivers.intel.use_sriov_version and reboot for the fix to take effect).
  - Added registry key to switch to newer intel GPU driver.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch to out of tree i915 sriov driver.`  |  `x.drivers.intel.use_sriov_version`  |  bool  |  enabled / *disabled* (default)  |

```
- Fixed: Damaged filesystem after power loss.
- Fixed a 90-second timeout on LG Thin Clients and All-in-Ones that occurred when shutting down the system using the power button.
- Prevent misconfiguration of Active Directory/Kerberos domains in lower case letters. Setup now validates domain entries below Security>Active Directory/Kerberos to be in upper case and having valid characters and format.
- Added input validation in Setup under Security>Active Directory/Kerberos>Domain List, parameter Domain Controller.
- Fixed a delay when logging in with AD/Kerberos, Single Sign-On, or UMS as Identity Broker.
- Fixed handling for displays with non-unique identifiers (serial number)
- Fixed setting the logged on user at AD/Kerberos login.
- Fixed XKB level type for ca(multix) to match expected layout behavior.
- Fixed VM startup via the IGEL Managed Hypervisor (IMH) app.
- Fixed an issue where some laptops failed to properly suspend when the lid was closed, leaving the system in an unusable state.
- Fixed a system tray crash that could occur on laptops after waking from suspend.
- Fixed an issue where dialog windows could appear blank in virtualized environments by disabling DRI3 rendering.

- **App Management**

	- Fixed the reported state of the app installation.

- **Network**

	- Fixed long fallback times for 802.1X on Ethernet by making the NetworkManager setting `connection.auth-retries` configurable, allowing faster transition to unauthenticated connections when authentication is not required.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Authentication retries`  |  `network.interfaces.ethernet.device%.ieee8021x.auth_retries`  |  integer  |  3 *Default*  |

```
	    - For reducing long fallback times it is recommended to set the new parameter to 1.
	    - For the same purpose existing parameters may also be tuned: `network.interfaces.ethernet.device%.ieee8021x.auth_attempts` should be set to 1 and `network.interfaces.ethernet.device%.wait_for_link_config` (Default 1 second) may have to be increased. In order to make the single authentication attempt fail more quickly `network.interfaces.ethernet.device%.ieee8021x.auth_timeout` can be reduced (Default 30 seconds).
	- Proxy support: Disabled DNS WPAD usage, if there is a PAC URL configured or received via DHCP. Additionally, the PAC cache is no longer purged when credentials are present.
	- Fixed WiFi setting bssid_whitelist and 802.1X authentication settings phase[12]_direct
	- Fixed MAC address passthrough parameter network.interfaces.ethernet.device%.mac_source: Before taking the MAC address from another network interface and disabling it, a check is now performed if the interface is enabled in the IGEL Setup which is to receive the MAC address. If the interface is not enabled, the mapping will fail with a syslog entry: "failed: DEV is not enabled".
		    - Additionally, interface table numbering was fixed, making it possible now to take MAC address from interface 1 (previously failing with "ODEV not present" message)
	- Removed all Wake On LAN option except for "Wake on magic packet" from IGEL Setup page `Network > LAN Interfaces > Interface % > Wake on LAN`. The removed settings can still be configured via the registry:
	    - `network.interfaces.ethernet.device%.wol.wake_arp`
	    - `network.interfaces.ethernet.device%.wol.wake_bcast`
	    - `network.interfaces.ethernet.device%.wol.wake_mcast`
	    - `network.interfaces.ethernet.device%.wol.wake_phy`
	    - `network.interfaces.ethernet.device%.wol.wake_ucast`
	- Fixed an issue where proxy authentication errors were displayed too early or before any credentials were entered on the login screen.
	- Fixed Ethernet connection establishment reliability, particularly after briefly unplugging the network cable.
	- Fixed issue with registry settings for rtw89-driver not being applied.

- **WiFi**

	- Fixed WiFi support for some devices by adding missing INTEL/iwlwifi driver firmware files.

- **Smartcard**

	- Fixed memory leak in smartcard resource manager pcsc-lite.
	- Fixed handling of smartcard reader state changes in smartcard resource manager pcsc-lite.
	- Fixed smartcard reader detection in some cases.
	- Fixed smartcard redirection in IGEL Azure Virtual Desktop, IGEL Windows 365, IGEL Remote Desktop and IGEL Remote Desktop Web Access applications.
	- Fixed OpenSC detection of certain PIV smart cards.

- **HID**

	- Fixed keyboard input with Japanese layout.
	- Fixed the issue that touchscreen devices were always enabled. If the touchscreen does not work after update, it can be re-enabled in Setup under User Interface > Input > Touchscreen.

- **CUPS Printing**

	- Fixed usage of gutenprint printer drivers by removing them from the base system. These drivers are already included in the CUPS Printing app and cannot be provided in both locations.

- **Shadowing/VNC**

	- Fixed mouse cursor handling with Shadowing/VNC. Added new `Cursor Options` parameter:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Cursor Options`  |  `network.vncserver.cursor_mode`  |  [Fixed-arrow (Default)][Dynamic][Dynamic+Fixed-arrow]  |  *Fixed-arrow (Default)*  |

```
	    - `Fixed-arrow`: The viewer always sees a fixed arrow, regardless of the client’s cursor.
	    - `Dynamic`: The cursor shape changes dynamically; the viewer sees client's cursor shapes.
	    - `Dynamic + Fixed-arrow`: The viewer sees both, the fixed arrow and the client's cursor.

- **Audio**

	- Fixed audio support for LG 24CQ651N: The internal mic boosting has been disabled in order to fix the over-sensitivity problem. However, in the UI tool it will still show up as ~30% volume.
	- Fixed headphone support on LG CL600 devices when a DisplayPort monitor with speakers is connected.
	- Fixed: Audio speaker behavior on Lenovo M75q Gen 5 (AMD) when a jack was inserted. Both devices can now be selected and are working correctly.
	- Fixed TRRS headset on LG 24CN650
	- Fixed double microphone entries in audio tray for Dell Optiplex 3000 hardware.
	- Fixed: Volume set by UMS was only applied after a reboot; it now correctly takes effect whenever a new device is connected.
	- Fixed the incorrect creation of an internal audio card when the system bell was set to off.
	- Fixed issue with speaker not working on LG Gram 14ZD90RU Ext-0050 when audio jack was plugged in. Now both audio options can be selected and are working.
	- Fixed microphone over-sensitivity on LG 24CQ651N by disabling the internal mic input.

- **Hardware**

	- Fixed issues related to MST (Multi-Stream Transport) docking stations.
	- Updated fwupd to version 2.0.7-1
	- Fixed: Rare issue where assigning a predictable network interface name to an Ethernet interface failed due to excessive name length. As a result, the interface was not automatically configured.
	- The DisplayPort Multistream (DP MST) hotplug quirk can now be disabled by the registry setting `x.xserver%.quirks.dp_mst_hotplug`
	  - Changed the default value of the registry setting, "default" is the same as "always" unless the quirk is not supported by the hardware.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Quirk to improve DP MST hotplug behaviour.`  |  `x.xserver%.quirks.dp_mst_hotplug`  |  [default][always][never]  |  *default*  |

```
	- Added optional workarounds to the DisplayPort Multistream (DP MST) hotplug quirk.
	  - These workarounds fix issues with black screens after hotplugging a display from a docking station.
	  - They can be enabled by the registry setting "x.xserver%.quirks.screen_stay_black"
	- Fixed missing WiFi firmware for HP EliteBook 6 G1i 16 and Dell Pro 16 Plus notebooks.
	- Added registry key to encapsulate the fix for "keyboard input loss in screen lock after monitor changes, such as when adding or removing a docking station".
```

|  Registry    |  Range       |
| ------ | ------ |
|  `x.xserver0.quirks.hotplug_lockscreen`  |  [ *default* ][always][never]                        |

```
	- Fixed boot issues on Dell Wyse 5000 series devices (including Wyse 5070 and Wyse 5470 AIO) after a bootcode update. EFI boot variables are now recreated automatically.
	- Fixed device type for Lenovo V100q in "About" page.
	- Keyboard does not freeze anymore when using Dell HR024 headsets
	- Lowered power consumption of Lenovo M70q Gen6 by changing the default ethernet driver to the RealTek r8168 ethernet driver.
	- Fixed display issues by disabling Panel Self Refresh on affected AMD Krackan Point devices using the amdgpu driver (including Lenovo T14 Gen 6 AMD). Added new setup parameter `x.drivers.amdgpu.psr` to allow forcing Panel Self Refresh on or off. By default, the kernel setting is used (enabled for DCN 3.5+ devices).
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `AMDGPU panel self refresh`  |  `x.drivers.amdgpu.psr`  |  [Default][Enable][Disable]  |  *Default*  |

```
	- Fixed issues with laptop_mode power saving quirk.
	- Fixed the default disabled configuration of touch input on ELO touchscreen devices. If required, it can be enabled in Setup under User Interface > Input > Touchscreen.
	- Updated firmware for the amdgpu driver for potential stability improvements on Lenovo T14 Gen 6 AMD devices.
	- Fixed changed EDID behavior by disabling EDID fetching from ACPI _DDC for eDP displays by default when using the amdgpu driver. Added new registry key `x.drivers.amdgpu.acpi_edid` to control this behavior:
```

|  Parameter   |  Registry   |  Range      |  Value       |
| ------ | ------ | ------ | ------ |
|  `Attempt to fetch EDID for eDP displays from the ACPI _DDC...`  |  `x.drivers.amdgpu.acpi_edid`  |  [Default][Enable][Disable]  |  *Default*  |

```
	- Fixed that external screens connected to a Dell D6000 docking station did not show an image when used with a Dell Pro 14 Plus.
	- Fixed that Pepperl+Fuchs BTC22 and BTC24 devices were shown as not supported.

- **Remote Management**

	- Fixed license term handling so that the last day is now correctly included.
	- Fixed unreliability while applying remote settings.
	- Fixed start delay of the remote management during boot in devices with uninitialized unit id.
	- Fixed ensuring of user permissions for wallpaper files.
	- Fixed aborting of a local command in case of disconnect from the UMS.
	- Fixed transferring of PKCS12 files as a "Common Certificate" or "SSL Certificate" file type.
	- Fixed UMS connection handling to be more robust when igelrmserver DNS entry is pointing to an incorrect UMS server.
	- Fixed an issue where the start button filename for CI customization could not contain spaces.
	- Fixed sync of locally made changes while registering in the UMS.
	- Fixed a sporadic unexpected stop of the remote management service during VM installation via the IGEL Managed Hypervisor App.
	- Fixed CIC profiles using custom data partition.
	- Fixed exceeded string limit of the error string in the apps status disturbing the UMS communication.
	- Fixed visibility of user notifications — messages and dialogs related to remote management now appear on the lock screen.
	- Fixed a possible failure of the remote management while interacting with the IGEL apps management.
	- Fixed: Hardware address (MAC) detection. Network interfaces without a hardware device are now excluded when determining the active MAC address.
	- Fixed removal of apps installed by UMS. The uninstall action is now invoked when no apps are assigned to the device anymore.
	- Fixed automatic triggering of reconfiguration actions. Reconfiguration is now triggered even if the “apply settings” dialog closes due to a timeout.
	- Fixed access OpenSSL trust store for user applications.
	- Fixed file transfer of files beginning with //.
	- Fixed: Reconnection to UMS in case of network interruptions.
	- Fixed: Send the IP from the VPN connection if it is used for UMS connection.
	- Fixed installation of CA certificates classified as 'Browser Certificate', now a such certificate is installed only in the certificate database for Firefox and Chromium.
	- Fixed: Assigned files will no longer be deleted after the update.
	- Fixed creating of missing directories while installing files, now the directories created on demand are owned by the root.
	- Fixed reconnecting mechanism when disconnect happens during initial data exchange between device and the UMS.
	- Fixed evaluation of DHCP options for auto-registering of the IGEL OS in the UMS if DHCP option 43 is used for encapsulation IGEL specific options.

- **IGEL Desktop**

	- Fixed an issue where the IGEL Application Launcher and About window had a 5-second delay when the Avahi daemon (a CUPS prerequisite) was installed. The windows now load instantly.
	- Fixed wrong reset of mirror mode to custom mode in display tray app.
	- Fixed screens stay black after hotplug of USB-C dockingstations.
	- Fixed display mirror group handling in the IGEL system tray.
	- Fixed: Keyboard input loss in screen lock after monitor changes, such as when adding or removing a docking station.

- **Licensing**

	- Fixed license for hardware based audio and video codecs to remain after expiration of the subscription.

- **Mobile Broadband**

	- Fixed WWAN FCC unlocking support on Lenovo ThinkPad T14 Gen 5 (Type 21MD) laptops using the Quectel EM061K-GL WWAN module.
	- Fixed WWAN FCC unlocking support for the Quectel EM061K-GL WWAN module for the additional devices: Lenovo ThinkPad T14 Gen 5 (Intel/AMD( and Lenovo ThinkPad L13 Gen 5 (Intel).

- **Virtualization**

	- Fixed IGEL OS running as a virtual machine on a SINA Workstation S:
		- Added detection method to identify SINA WS host from IGEL OS.
		- Removed the VBoxClient clipboard and drag&drop services.
		- Added VBoxClient vmsvga support.
	- Revised VirtualBox service detection
	- Fixed: Bootsplash issue with SINA workstation

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- Shadowing may flicker on older Intel devices without modesetting due to limitations of the legacy graphics driver.

- **OSC Installer**

	- On Lenovo T14 Gen 6 Intel devices, the OSC may display a black screen with no desktop during a standard boot. A failsafe boot is required to access the OSC installer system.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Browser windows cannot be moved using touch input, while other applications are unaffected. This has been observed with Firefox, Microsoft Edge, and Chromium.
		    - Workaround: Enable server-side window decoration.

- **Application Launcher**

	- The Zoom session currently appears without an icon in the Application Launcher.
	- Applications launched via the Application Launcher may close when the launcher is closed.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
	- On several hardware configurations, the internal audio is no longer available for selection when an audio jack is connected.
	- After suspend/resume, the audio tray icon may sporadically disappear and audio playback is not possible.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to “Never.”
	- Dell Wyse 3040 devices with 2 GB RAM may experience poor operating performance.
	- HP mt645 G8 devices with HP USB-C Dock G6 do not wake from suspend and cannot be powered off via UMS.
	- Wake-on-LAN is not working on Lenovo ThinkPad L15 Gen 4 AMD and Lenovo ThinkPad L16 Gen1 AMD devices from suspended or powered-off states.
	- On LG 34CR650 AIO devices, changing an external monitor’s orientation to “Inverted” can cause the internal display to turn black until reboot.
	- When a device is connected to an HP E27K G5 monitor via USB-C, it may wake from suspend automatically after approximately 20 seconds.
	- Sporadic system freezes may occur on newer AMD chipsets (AMD Ryzen AI) with the amdgpu graphics driver.

- **Accessibility**

	- The screen reader (accessibility feature) currently does not work with the following apps:
		- IGEL Setup
		- IGEL First Boot Wizard
		- IGEL Start Menu
		- IGEL System Tray apps (volume, network,  notifications, ...)
		- VPN and SSO login dialogs

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
	- In multi-monitor setups, the task switcher is only displayed on one monitor instead of all connected displays.
	- After a fresh installation, the scrolling method shown in the Tray App may not match the actual behavior. This is resolved after a reboot.
	- When launching an application via Omnissa Horizon, the taskbar may briefly disappear before reappearing.
	- After changing the primary display and reassigning the taskbar monitor, icons move correctly but the taskbar remains on the original monitor.
	- With “Taskbar auto hide” set to “Always” the taskbar may invert its behavior (show/hide) after a delay, becoming visible when the cursor is away and hidden when hovering over it.
	- When using a taskbar spanning two monitors, the taskbar does not remain visible on the second monitor while a fullscreen session is active on the first. This prevents access to tray applications without leaving the fullscreen session.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-04-08 - [12.7.6](https://app.igel.com/app/base_system/12.7.6)

```
The new BUILD 12.7.6 (Rolling Release) for IGEL Workspace is ready.

These are the release notes published with that release:

Supported Devices  
-------------------------------------------------------------------------------
```

[Supported IGEL OS 12 devices](https://kb.igel.com/os12-supported-hardware)

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1772008331           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.4-1igel1772694990            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1771407404     |
| Xorg X11 Server                           | 21.1.20-1igel1761803077          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1756470008           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.50.1-1~deb12u1igel1761716819   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.1.10-dfsg-1igel1749619644      |
| Virtualbox X11 Guest Utils                | 7.1.10-dfsg-1igel1749619644      |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.5

## New Features

- Added TPM-based device encryption support for HP t740 and t755. (requires 12.7.6 and above; downgrades below 12.7.6 are not supported)

- **Remote Management**

	- Added additional remote management status information to the device information bundle for support.

## Security Fixes

- Fixed boot code to prevent unauthenticated root access via boot parameters.
- Fixed inetutils security issues CVE-2026-32746, CVE-2026-28372, CVE-2026-24061 and CVE-2023-40303.

## Resolved Issues

- Fixed broken theme icons.
- Fixed XKB level type for ca(multix) to match expected layout behavior.
- Fixed VM startup via the IGEL Managed Hypervisor (IMH) app.
- Fixed timezone selection in Time & Date tray.

- **Network**

	- Fixed an issue where proxy authentication errors were displayed too early or before any credentials were entered on the login screen.
	- Fixed issue with registry settings for rtw89-driver not being applied.

- **Hardware**

	- Fixed the default disabled configuration of touch input on ELO touchscreen devices. If required, it can be enabled in Setup under User Interface > Input > Touchscreen.
	- Updated firmware for the amdgpu driver for potential stability improvements on Lenovo T14 Gen 6 AMD devices.
	- Fixed that Pepperl+Fuchs BTC22 and BTC24 devices were shown as not supported.

- **Remote Management**

	- Fixed reconnecting mechanism when disconnect happens during initial data exchange between device and the UMS.
	- Fixed evaluation of DHCP options for auto-registering of the IGEL OS in the UMS if DHCP option 43 is used for encapsulation IGEL specific options.

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to “Never.”

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2026-02-10 - [12.7.5](https://app.igel.com/app/base_system/12.7.5)

```
The new BUILD 12.7.5 for IGEL Workspace is ready.

These are the release notes published with that release:
```

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1738822597           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.3-1igel1738566034            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1769149139     |
| Xorg X11 Server                           | 21.1.20-1igel1761803077          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1756470008           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.50.1-1~deb12u1igel1761716819   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.1.10-dfsg-1igel1749619644      |
| Virtualbox X11 Guest Utils                | 7.1.10-dfsg-1igel1749619644      |
| Open VM Tools                             | 12.2.0-1+deb12u4                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u4                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.4

## New Features

- Added support for Hebrew keyboard layout. This is configurable on User Interface > Language setup page.

- **HID**

	- Added new `Multitouch Gestures` setup page in IGEL Setup.
	    - This new page can be found in User Interface > Input > Touchscreen.
	- Added new parameters for handling different touchscreen gestures.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `3 fingers swipe down to show desktop`  |  `userinterface.touchscreen.multitouchgestures.threefingershowdesktop`  |  bool  |  enabled / *disabled* (default)  |
|  `Enable multitouch gestures`  |  `userinterface.touchscreen.multitouchgestures.enabled`  |  bool  |  enabled / *disabled* (default)  |
|  `2 fingers right click`  |  `userinterface.touchscreen.multitouchgestures.twofingersrightclick`  |  bool  |  enabled / *disabled* (default)  |
|  `2 fingers scroll`  |  `userinterface.touchscreen.multitouchgestures.twofingerscroll`  |  bool  |  enabled / *disabled* (default)  |

```

	    - `2 fingers scroll` : Enables scrolling in all directions (left, right, up and down).
	    - `3 fingers swipe down to show desktop` : If the desktop is already being shown, restore all the windows.

- **Driver**

	- Added Linux bonding driver module

- **Hardware**

	- Added hardware support for Lenovo ThinkStation P3 Tiny Gen 2.
	- Added hardware support for Lenovo ThinkCentre Neo 50q Gen 5.
	- Added hardware support for Esterline Medigenic keyboard.
	- Added hardware support for LG 24CR660 and LG 24CR661.
	- Added Quectel EM160R-GL WWAN and Quectel RM520N-GL WWAN support for Lenovo T14 Gen 6 (AMD).

- **Accessibility**

	- Added: Accessibility option to magnify on-screen content.
		- Path: IGEL Setup -> User Interface -> Accessibility -> Screen magnifier

- **SSO**

	- Added support for configurable SSO redirect URIs. While the default remains `http://localhost/callback`, using `http://127.0.0.1/callback` is now recommended. Ensure the configured value matches the redirect URI in your Identity Provider (IdP).
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Redirect URI`  |  `auth.cloudidp.redirect_uri`  |  string  |  http://localhost/callback *Default*  |

```

## Security Fixes

- Fixed pam security issue CVE-2025-6020.
- Fixed open-vm-tools security issue CVE-2025-41244.
- Fixed openvpn security issues CVE-2025-13086 and CVE-2025-12106.
- Fixed gdk-pixbuf security issue CVE-2025-7345.
- Fixed cups-filters security issues CVE-2025-64524, CVE-2025-64503 and CVE-2025-57812.
- Fixed samba security issues CVE-2018-14628, CVE-2025-10230 and CVE-2025-9640.
- Fixed libpng1.6 security issues CVE-2025-66293, CVE-2025-65018, CVE-2025-64720, CVE-2025-64506 and CVE-2025-64505.
- Fixed libsodium security issue CVE-2025-69277.
- Fixed libssh security issues CVE-2025-8277, CVE-2025-8114, CVE-2025-5987, CVE-2025-5372, CVE-2025-5351, CVE-2025-5318, CVE-2025-4878 and CVE-2025-4877.
- Fixed libxml2 security issues CVE-2025-9714 and CVE-2025-7425.
- Fixed gnupg2 security issue CVE-2025-68973.
- Fixed rsync security issue CVE-2025-10158.
- Fixed qemu security issue CVE-2025-11234.
- Fixed nvidia-graphics-drivers security issues CVE-2025-23286 and CVE-2025-23279.
- Fixed llvm-toolchain-19 security issue CVE-2024-7883.
- Fixed libarchive security issue CVE-2025-60753.

## Resolved Issues

- Fixed calendar appearing on the wrong screen in a multi-monitor configuration
- Improved mouse acceleration configuration
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable mouse acceleration (only for new accel variant)`  |  `userinterface.mouse.enable_acceleration`  |  bool  |  *enabled* (default) / disabled  |
|  `Use new mouse accel variant`  |  `userinterface.mouse.use_new_accel_variant`  |  bool  |  enabled / *disabled* (default)  |

```
- Fixed a 90-second timeout on LG Thin Clients and All-in-Ones that occurred when shutting down the system using the power button.
- Added input validation in Setup under Security>Active Directory/Kerberos>Domain List, parameter Domain Controller.
- Fixed a delay when logging in with AD/Kerberos, Single Sign-On, or UMS as Identity Broker.
- Fixed setting the logged on user at AD/Kerberos login.
- Fixed applying OpenSSH client modifications on boot - settings in IGEL Setup should now be applied even if the OpenSSH server is disabled.

- **Network**

	- Proxy support: Disabled DNS WPAD usage, if there is a PAC URL configured or received via DHCP. Additionally, the PAC cache is no longer purged when credentials are present.

- **Audio**

	- Updated KB article about default audio device configuration:  https://kb.igel.com/en/igel-os-base-system/current/audio-in-igel-os-12
	  - With this new parameter the last default audio device is restored after reboot:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Force default audio device after reboot`  |  `multimedia.force_default_after_reboot`  |  bool  |  enabled / *disabled* (default)  |

```

- **Hardware**

	- Fixed boot issues on Dell Wyse 5000 series devices (including Wyse 5070 and Wyse 5470 AIO) after a bootcode update. EFI boot variables are now recreated automatically.
	- Lowered power consumption of Lenovo M70q Gen6 by changing the default ethernet driver to the RealTek r8168 ethernet driver.
	- Fixed issues with laptop_mode power saving quirk.
	- Fixed that touchscreen devices were always enabled.

- **Remote Management**

	- Fixed: Reconnection to UMS in case of network interruptions.
	- Fixed: Send the IP from the VPN connection if it is used for UMS connection.

- **Virtualization**

	- Fixed: Bootsplash issue with SINA workstation

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```

	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to "Never."

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-12-09 - [12.7.4](https://app.igel.com/app/base_system/12.7.4)

```
The new BUILD 12.7.4 for IGEL Workspace is ready.

These are the release notes published with that release:
```

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1738822597           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.3-1igel1738566034            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1762770033     |
| Xorg X11 Server                           | 21.1.20-1igel1761803077          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1756470008           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.50.1-1~deb12u1igel1761716819   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.1.10-dfsg-1igel1749619644      |
| Virtualbox X11 Guest Utils                | 7.1.10-dfsg-1igel1749619644      |
| Open VM Tools                             | 12.2.0-1+deb12u3                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u3                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.3

## New Features

- Added: In the Config Dialog / IGEL Setup, slider parameters now show display names instead of numeric values for special cases.

- **App Management**

	- Added: Automatic discovery for Distributed Peer Updates -  IGEL OS devices in the same subnet now automatically collaborate to reduce downloads from the UMS or the App Portal.
		- When a device needs to install a specific app/version, it first attempts to retrieve it from a peer device.
		- If the app/version is not yet available from one of the peers, it will be downloaded by one of the devices while the other devices wait for the operation to complete. The other devices will then coordinate and install via distributed peer update.
		- If only a single device requests an app/version, behavior remains unchanged: the device downloads directly from UMS or the App Portal.
	- To enable distributed peer updates:
		- Turn on System > Update > Distributed Peer Update Server
		- Turn on System > Update > IGEL Discovery

- **Network**

	- Added a configuration option for disabling the igel-dconf-monitor.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Disable dconf monitor (admin and debug use only)`  |  `network.proxy.settings.sys_proxy_dconf_disable`  |  bool  |  enabled / *disabled* (default)  |

```
- **Hardware**

	- Added support for LG gram Book 15UT50T Mobile Thin Client.
	- Added support for Lenovo 13w 2-in-1 Gen 3.
	  - Added support for F1-F11 function keys.
	    - F1: mute audio.
	    - F2/F3: increase/decrease audio.
	    - F4: mute microphone.
	    - F5/F6: decrease/increase brightness.
	    - F7: display configuration; open IGEL display configuration.
	    - F8: airplane mode.
	    - F9: open settings; open IGEL setup.
	    - F10: lock screen; screen is locked if local user password is set.
	    - F11: switch windows; cycle between open windows if 'Switch focus to next window' hotkey is enabled (by default). Otherwise, don't do anything.
	- Added support for Lenovo 500w 2-in-1 Gen 5.
	  - Added support for F1-F11 function keys.
	    - F1: mute audio.
	    - F2/F3: increase/decrease audio.
	    - F4: mute microphone.
	    - F5/F6: decrease/increase brightness.
	    - F7: display configuration; open IGEL display configuration.
	    - F8: airplane mode.
	    - F9: open settings; open IGEL setup.
	    - F10: lock screen; screen is locked if local user password is set.
	    - F11: switch windows; cycle between open windows if 'Switch focus to next window' hotkey is enabled (by default). Otherwise, don't do anything.
	- Added support for  Lenovo ThinkPad L16 Gen 2 (Intel).
	- Added special function key support for Lenovo L16 Gen2 (Intel).
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)
	- Added support for Lenovo ThinkPad T14 Gen 6 (AMD).
	  - Added special function key support for Lenovo T14 Gen6 (AMD).
	    - F1: Volume mute
	    - F2: Volume down
	    - F3: Volume up
	    - F4: Microphone mute
	    - F5: Brightness down
	    - F6: Brightness up
	    - F7: Display configuration
	    - F8: Mode (power)
	    - F9: Screenshot (+CTRL)
	    - F10: Snipping tool (+CTRL)
	    - F12: Jump to browser URL (+CTRL)

- **Remote Management**

	- Added new DHCP options for igelrmserver-port, igelrmserver-auth and igelrmserver-ca-hash.
	- Changed: Certificates in DER format are now also removed when they are no longer assigned via UMS.
	- Fixed: Excluding of parameters while applying remote settings.

- **App Bios Hp**

	- Updated hpuefi kernel module to version 3.25, used by HP Bios Tools App.

- **IGEL Desktop**

	- Added: Accessibility option to increase the mouse pointer size.
		- Path: IGEL Setup -> User Interface -> Accessibility -> Mouse Pointer Size

- **Mobile Broadband**

	- Added WWAN FCC unlocking support with the Quectel EM061K-GL WWAN module on the following devices: Lenovo ThinkPad T14 Gen 5 Intel/AMD, Lenovo ThinkPad L13 2-in-1 Gen 6, Lenovo ThinkPad L13 Gen 6, Lenovo ThinkPad L16 Gen 2 Intel/AMD and Lenovo ThinkPad L14 Gen 6 Intel/AMD.
	- Added WWAN FCC unlocking support for the Quectel EM160R-GL WWAN module on the following devices: Lenovo ThinkPad L14 Gen 6 Intel/AMD.
	- Added SAR configuration support for the Quectel EM061K-GL WWAN module on the following devices: Lenovo ThinkPad L13 Gen 6 Intel/AMD.

## Security Fixe>s

- Fixed webkit2gtk security issue CVE-2025-43343.
- Fixed wpewebkit security issues CVE-2025-6558, CVE-2025-43265, CVE-2025-43240, CVE-2025-43228, CVE-2025-43227, CVE-2025-43216, CVE-2025-43212, CVE-2025-43211, CVE-2025-31278, CVE-2025-31273 and CVE-2025-24189.
- Fixed libwebsockets security issues CVE-2025-11678 and CVE-2025-11677.
- Fixed openssh security issues CVE-2025-61985 and CVE-2025-61984.
- Fixed bind9 security issues CVE-2025-8677, CVE-2025-40780 and CVE-2025-40778.
- Fixed ghostscript security issues CVE-2025-7462, CVE-2025-59799 and CVE-2025-59798.
- Fixed tiff security issue CVE-2025-9900.
- Fixed xorg-server security issues CVE-2025-62231, CVE-2025-62230 and CVE-2025-62229.

## Resolved Issues

- Fixed: Sporadic panel / Start Menu crashes when logging in.
- Fixed: Issue where not all resolutions worked with HP G series devices and some HDMI monitors. (Set following registry key x.drivers.intel.use_sriov_version and reboot for the fix to take effect).
  - Added registry key to switch to newer intel GPU driver.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch to out of tree i915 sriov driver.`  |  `x.drivers.intel.use_sriov_version`  |  bool  |  enabled / *disabled* (default)  |

```
- **Network**

	- Removed all Wake On LAN option except for "Wake on magic packet" from IGEL Setup page `Network > LAN Interfaces > Interface % > Wake on LAN`.
	- The removed settings can still be configured via the registry:
```

| | | | | |
| ----- | ---- | ---- | ---- | ---- |
|  network.interfaces.ethernet.device%.wol.wake_arp  |  network.interfaces.ethernet.device%.wol.wake_bcast  |  network.interfaces.ethernet.device%.wol.wake_mcast  |  network.interfaces.ethernet.device%.wol.wake_phy  |  network.interfaces.ethernet.device%.wol.wake_ucast  |

```
- **WiFi**

	- Fixed WiFi support for some devices by adding missing INTEL/iwlwifi driver firmware files.
- **Smartcard**
	- Fixed OpenSC detection of certain PIV smart cards.

- **Audio**

	- Fixed double microphone entries in audio tray for Dell Optiplex 3000 hardware.
	- Updated KB article about default audio device configuration:  https://kb.igel.com/en/igel-os-base-system/current/audio-in-igel-os-12
	  - With this new parameter the last default audio device is restored after reboot:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Force default audio device after reboot`  |  `multimedia.force_default_after_reboot`  |  bool  |  enabled / *disabled* (default)  |

```
- **Remote Management**

	- Fixed: Hardware address (MAC) detection. Network interfaces without a hardware device are now excluded when determining the active MAC address.
	- Fixed removal of apps installed by UMS. The uninstall action is now invoked when no apps are assigned to the device anymore.
	- Fixed automatic triggering of reconfiguration actions. Reconfiguration is now triggered even if the "apply settings" dialog closes due to a timeout.
	- Fixed access OpenSSL trust store for user applications.
	- Fixed file transfer of files beginning with //.

- **Licensing**

	- Fixed license for hardware based audio and video codecs to remain after expiration of the subscription.

- **Mobile Broadband**

	- Fixed WWAN FCC unlocking support on Lenovo ThinkPad T14 Gen 5 (Type 21MD) laptops using the Quectel EM061K-GL WWAN module.
	- Fixed WWAN FCC unlocking support for the Quectel EM061K-GL WWAN module for the additional devices: Lenovo ThinkPad T14 Gen 5 (Intel/AMD( and Lenovo ThinkPad L13 Gen 5 (Intel).

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as pComponent Versions
```

-----

## 2025-10-28 - [12.7.3](https://app.igel.com/app/base_system/12.7.3)

```
The new BUILD 12.7.3 for IGEL Workspace is ready.

These are the release notes published with that release:
```

Component Versions
-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1738822597           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.3-1igel1738566034            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1760430111     |
| Xorg X11 Server                           | 21.1.16-1.3igel1750654224        |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1756470008           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.48.7-1igel1758790938           |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.1.10-dfsg-1igel1749619644      |
| Virtualbox X11 Guest Utils                | 7.1.10-dfsg-1igel1749619644      |
| Open VM Tools                             | 12.2.0-1+deb12u3                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u3                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.2

## New Features

- Added: Enabled BTF (BPF Type Format) in the kernel to provide additional type information for security software.
- Added: In Setup Assistant, users can now enter an optional structure tag before onboarding with their email address.

- **Hardware**

	- Added hardware support for Lenovo ThinkStation P3 Ultra SFF Gen2.
	- Added hardware support for LG Gram 14Z(D)90RU
	- Added special function key support for LG Gram 14Z(D)90RU:
	    - Fn+F2: Brightness down
	    - Fn+F3: Brightness up
	    - Fn+F5: Touchpadd on/off
	    - Fn+F6: Airplane mode on/off
	    - Fn+F7: Display configuration
	    - Fn+F8: Keyboard backlight
	    - Fn+F9: Reader mode
	    - Fn+F10: Volume off
	    - Fn+F11: Volume down
	    - Fn+F12: Volume up
	- Added support for newer Intel GPUs with the XE driver.
	Added registry key for XE DRM Intel driver
```

|  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ |
|  `Prefer XE DRM kernel driver over i915 one.`  |  `x.drivers.intel.prefer_xe`  |  bool  |  *Auto*  |  [Auto][True][False]  |
|  `Disable the loading of the xe DRM driver.`  |  `x.drivers.intel.disable_xe`  |  bool  |  enabled / *disabled* (default)  |  |

```
	- Added hardware support for Lenovo V100q

- **IGEL Desktop**

	- Added ability to lock down the file chooser to its initial startup folder. When the registry key userinterface.gtk.filechooser.lock_to_startup_folder is enabled, users can no longer browse the filesystem using the path bar or side panel buttons in the file chooser.
```

|  Parameter       |  Registry        |  Value           |
| ------ | ------ | ------ |
|  `Access only to initial folder`  |  `userinterface.gtk.filechooser.lock_to_startup_folder`  |  enabled / **disabled** (default)   |

```
- **OSCW**

	- Added support for 802.1x network settings and certificate rollout via OSCW during conversion to IGEL OS12.

## Security Fixes

- Updated Intel Microcode to version 20250812.
- Updated AMD cpu microcode to version from July 29 2025.
- Fixed udisks2 security issue CVE-2025-8067.
- Fixed ffmpeg security issues CVE-2025-22919, CVE-2025-0518, CVE-2024-35368, CVE-2024-35367, CVE-2024-31582, CVE-2023-6605, CVE-2023-6604, CVE-2023-6602, CVE-2023-50008, CVE-2023-50007 and CVE-2023-49502.
- Fixed libxml2 security issues CVE-2025-7425, CVE-2025-6170, CVE-2025-6021, CVE-2025-49796 and CVE-2025-49794.
- Fixed libxslt security issues CVE-2025-7424 and CVE-2023-40403.
- Fixed wpa security issue CVE-2022-37660.
- Fixed glibc security issue CVE-2025-8058.
- Fixed libsoup3 security issues CVE-2025-8058, CVE-2024-52531, CVE-2024-52532, CVE-2025-32051, CVE-2025-32052, CVE-2025-32053, CVE-2025-32050, CVE-2025-2784, CVE-2025-2784, CVE-2024-52531, CVE-2024-52532, CVE-2024-52531, CVE-2024-52530, CVE-2025-32909, CVE-2025-32910, CVE-2025-32911, CVE-2025-32913, CVE-2025-46420, CVE-2025-32910, CVE-2025-32912, CVE-2025-32906 and CVE-2025-46421.
- Fixed setuptools security issue CVE-2025-47273.
- Fixed libarchive security issues CVE-2025-5917, CVE-2025-5916, CVE-2025-5915 and CVE-2025-5914.
- Fixed cjson security issues CVE-2025-57052, CVE-2023-53154 and CVE-2023-26819.
- Fixed curl security issue CVE-2023-27534.
- Fixed expat security issues CVE-2024-8176, CVE-2024-50602 and CVE-2023-52425.
- Fixed iperf3 security issues CVE-2025-54350 and CVE-2025-54349.
- Fixed jq security issue CVE-2025-48060.
- Fixed openjpeg2 security issue CVE-2025-50952.
- Fixed perl security issues CVE-2025-40909 and CVE-2023-31484.
- Fixed libsndfile security issues CVE-2024-50612 and CVE-2022-33065.
- Fixed sqlite3 security issue CVE-2025-6965.
- Fixed python-zipp security issue CVE-2024-5569.
- Fixed cups security issues CVE-2025-58364 and CVE-2025-58060.
- Fixed webkit2gtk security issues CVE-2025-6558, CVE-2025-43368, CVE-2025-43356, CVE-2025-43342, CVE-2025-43272, CVE-2025-43265, CVE-2025-43240, CVE-2025-43228, CVE-2025-43227, CVE-2025-43216, CVE-2025-43212, CVE-2025-43211, CVE-2025-31278, CVE-2025-31273, CVE-2025-31257, CVE-2025-31215, CVE-2025-31206, CVE-2025-31205, CVE-2025-31204, CVE-2025-24223, CVE-2025-24189, CVE-2023-42970 and CVE-2023-42875.
- Fixed openssl security issues CVE-2025-9232 and CVE-2025-9230.
- Fixed libarchive security issues CVE-2025-5917, CVE-2025-5916, CVE-2025-5915, CVE-2025-5914, CVE-2025-1632, CVE-2024-26256 and CVE-2024-20696.

## Resolved Issues

- Fixed ghostscript font substitution of Microsoft web fonts like Arial.
- Fixed: When the system is configured as a Wake-on-LAN proxy, shutdown, reboot, or suspend operations are now properly inhibited. A warning notification is displayed to inform users that the system must remain running permanently.
- Fixed issue where "Lid close action" = "Turn off display" causes external screen to turn off only when internal screen is disabled before lid is closed
- The shortcut key combinations CTRL + ALT + Numpad (+) and CTRL + ALT + Numpad (−) are now correctly recognized within Remote Desktop sessions.
- Fixed: Damapp.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCged filesystem after power loss.

- **WiFi**

	- Fixed connection issues with mt7925e Wi-Fi driver.

- **Shadowing/VNC**

	- Fixed mouse cursor handling with Shadowing/VNC:
	- Added `Cursor Options` parameter:
	 - Fixed-arrow: The viewer always sees a fixed arrow, regardless of the client’s cursor.
	 - Dynamic: The cursor shape changes dynamically; the viewer sees client's cursor shapes.
	 - Dynamic + Fixed-arrow: The viewer sees both, the fixed arrow and the client's cursor.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Cursor Options`  |  `network.vncserver.cursor_mode`  |  [Fixed-arrow (Default)][Dynamic][Dynamic+Fixed-arrow]  |  *Fixed-arrow (Default)*  |

```
- **Audio**

	- Fixed: Audio speaker behavior on Lenovo M75q Gen 5 (AMD) when a jack was inserted. Both devices can now be selected and are working correctly.
	- Fixed: Volume set by UMS was only applied after a reboot; it now correctly takes effect whenever a new device is connected.

- **Hardware**

	- Added registry key to encapsulate the fix for "keyboard input loss in screen lock after monitor changes, such as when adding or removing a docking station".
```

|  Registry    |  Range       |
| ------ | ------ |
|  `x.xserver0.quirks.hotplug_lockscreen`  |  [ *default* ][always][never]                        |

```
	- Fixed device type for Lenovo V100q in "About" page.

- **Remote Management**

	- Fixed CIC profiles using custom data partition.
	- Fixed exceeded string limit of the error string in the apps status disturbing the UMS communication.
	- Fixed visibility of user notifications — messages and dialogs related to remote management now appear on the lock screen.
	- Fixed app.

- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PC possible failure of the remote management while interacting with the IGEL apps management.

- **IGEL Desktop**

	- Fixed wrong reset of mirror mode to custom mode in display tray app.
	- Fixed: Keyboard input loss in screen lock after monitor changes, such as when adding or removing a docking station.
	- Fixed long (5 min) boot time when local Window Manager is disabled.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Local Windows Manager for this Display`  |  `windowmanager.wm0.enabled`  |  bool  |  *enabled* (default) / disabled  |

```
- **Virtualization**

	- Fixed IGEL OS running as a virtual machine on a SINA Workstation S:
		- Added detection method to identify SINA WS host from IGEL OS.
		- Removed the VBoxClient clipboard and drag&drop services.
		- Added VBoxClient vmsvga support.
	- Revised VirtualBox service detection

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
	- On Lenovo ThinkPad models equipped with AMD graphics, when connected to a USB-C Universal Dock driving multiple 4K displays via DisplayPort, system boot or reboot may result in incomplete display initialization. In these cases, one or more external displays may remain black while others function normally. Disconnecting and reconnecting the dock restores full multi-display functionality.
	- When using an HP G5 Dock, disconnecting and reconnecting the dock may cause display configurations (such as display order, resolution, and orientation) to be lost. After reconnection, displays may revert to default settings, requiring manual reconfiguration. For some devices, this issue can be mitigated by setting the registry key `x.xserver0.quirks.dp_mst_hotplug` to “Never.”

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-09-29 - [12.7.2](https://app.igel.com/app/base_system/12.7.2)

```
The new BUILD 12.7.2 for IGEL Workspace is ready.

These are the release notes published with that release:

Component Versions
```

-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1738822597           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.3-1igel1738566034            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1750914629     |
| Xorg X11 Server                           | 21.1.16-1.3igel1750654224        |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1756470008           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.46.6-1~deb12u1igel1739436979   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.1.10-dfsg-1igel1749619644      |
| Virtualbox X11 Guest Utils                | 7.1.10-dfsg-1igel1749619644      |
| Open VM Tools                             | 12.2.0-1+deb12u3                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u3                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.1

## New Features

- Implemented EU directive ErP Lot 6((EU) 2023/826): Added default power-management settings and a warning about increased energy consumption.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `System suspend on inactivity (battery mode)`  |  `system.power_management.system_standby.dc`  |  [After 1 min][After 2 mins][After 3 mins][After 5 mins][After 10 mins][After 15 mins][After 20 mins][After 25 mins][After 30 mins][After 45 mins][After 1 hour][After 2 hours][After 3 hours][After 4 hours][After 5 hours][After 6 hours][After 7 hours][After 8 hours][After 9 hours][After 10 hours][After 11 hours][After 12 hours][After 13 hours][After 14 hours][After 15 hours][After 16 hours][After 17 hours][After 18 hours][After 19 hours][After 20 hours][After 21 hours][After 22 hours][After 23 hours][After 24 hours][Never][Default]  |  *Default*  |
|  `System suspend/shutdown on inactivity`  |  `system.power_management.system_standby.ac`  |  [After 1 min][After 2 mins][After 3 mins][After 5 mins][After 10 mins][After 15 mins][After 20 mins][After 25 mins][After 30 mins][After 45 mins][After 1 hour][After 2 hours][After 3 hours][After 4 hours][After 5 hours][After 6 hours][After 7 hours][After 8 hours][After 9 hours][After 10 hours][After 11 hours][After 12 hours][After 13 hours][After 14 hours][After 15 hours][After 16 hours][After 17 hours][After 18 hours][After 19 hours][After 20 hours][After 21 hours][After 22 hours][After 23 hours][After 24 hours][Never][Default]  |  *Default*  |

```
- For new installations and factory preloads, “Default” sets suspend/shutdown to 20 minutes of inactivity.
	 - Added a warning about increased energy consumption if system.power_management.system_standby.ac is not between 1 minute and 20 minutes.

- **Network**

	- Added support for permanently storing 802.1X authentication usernames and passwords in the IGEL keyring when credentials are left empty in Setup.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Allow Saving Credentials`  |  `network.interfaces.ethernet.device%.ieee8021x.allow_saving_credentials`  |  [never][permanent]  |  *never*  |
|  `Allow Saving Credentials`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.allow_saving_credentials`  |  [never][permanent]  |  *never*  |

```

- **Multimedia**

	- Added FFMPEG-based multimedia codecs, replacing the previous ones with no change in functionality.
	- Added GStreamer tools:
	  - gst-play-1.0
	  - gst-discoverer-1.0

- **Remote Management**

	- Added support for the `UMS-as-CA-Proxy` feature enabling TLS certificate enrollment via UMS from an external CA instance. Certificates are configured in the IGEL Setup at `Security > Certificates`.
```

|  Parameter   |  Registry    |  Type        |  Value       |  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ | ------ | ------ | ------ | ------ |
|  `Friendly Name`        |  `system.security.certs.cert%.friendly_name`              |  string                            |  *`Device certificate`*  |  `Show notifications to the user`  |  `system.security.certs.show_user_notifications`  |  bool  |  true  |

```
	- Added new DHCP options for igelrmserver-port, igelrmserver-auth and igelrmserver-ca-hash.
	- Added a parameter for dumping of settings data into the debugging protocol dump.
```

|  Parameter       |  Registry        |  Value           |
| ------ | ------ | ------ |
|  `include vlist in protocol dump`  |  `debug.remotemanager.dump_vlist`                  |  enabled / **disabled** (default)    |

```
	- Added a downgrade lock of the base_system to a version older than 12.7.2 if the device lacks a valid Workspace Edition license.
- **Dual Boot BC/DR (IGEL OS)**
	- Added initial IGEL OS Dual Boot support, for BC/DR use cases.

- **IGEL Desktop**

	- Added tray icon support for OpenConnect VPN App.
	- Added support for display profiles. Different configurations of a monitor are stored / retrieved when used in different environments.

## Security Fixes

- Fixed atop security issue CVE-2025-31160.
- Fixed shadow security issues CVE-2023-4641 and CVE-2023-29383.
- Fixed open-vm-tools security issue CVE-2025-22247.
- Fixed systemd security issue CVE-2025-4598.
- Fixed network-manager security issue CVE-2024-6501.
- Fixed virtualbox security issues CVE-2025-30725, CVE-2025-30719, CVE-2025-30712, CVE-2025-21571, CVE-2025-21533, CVE-2024-21273, CVE-2024-21263, CVE-2024-21259, CVE-2024-21253 and CVE-2024-21248.
- Fixed openssh security issue CVE-2025-32728.
- Fixed openvpn security issue CVE-2025-2704.
- Fixed xorg-server security issues CVE-2025-49180, CVE-2025-49179, CVE-2025-49178, CVE-2025-49177, CVE-2025-49176, CVE-2025-49175 and CVE-2022-49737.
- Fixed gdk-pixbuf security issue CVE-2025-6199.
- Fixed gcc-12 security issue CVE-2023-4039.
- Fixed abseil security issue CVE-2025-0838.
- Fixed libavif security issues CVE-2025-48175 and CVE-2025-48174.
- Fixed libblockdev security issue CVE-2025-6019.
- Fixed libcap2 security issue CVE-2025-1390.
- Fixed ghostscript security issues CVE-2025-27836, CVE-2025-27835, CVE-2025-27834, CVE-2025-27833, CVE-2025-27832, CVE-2025-27831 and CVE-2025-27830.
- Fixed xz-utils security issue CVE-2025-31115.
- Fixed perl security issue CVE-2024-56406.
- Fixed poppler security issues CVE-2025-32365, CVE-2025-32364, CVE-2024-56378 and CVE-2023-34872.
- Fixed python3.11 security issues CVE-2025-1795 and CVE-2025-0938.
- Fixed openssl security issue CVE-2024-13176.
- Fixed libxslt security issues CVE-2025-24855 and CVE-2024-55549.
- Fixed net-tools security issue CVE-2025-46836.
- Fixed icu security issue CVE-2025-5222.
- Fixed libxml2 security issues CVE-2025-32415, CVE-2025-32414, CVE-2025-27113, CVE-2025-24928, CVE-2024-56171, CVE-2024-34459, CVE-2024-25062, CVE-2023-45322, CVE-2023-39615 and CVE-2022-49043.
- Fixed qtbase-opensource-src security issue CVE-2025-5455.
- Fixed jpeg-xl security issues CVE-2024-11498, CVE-2024-11403, CVE-2023-35790 and CVE-2023-0645.
- Fixed gst-plugins-bad1.0 security issue CVE-2025-6663.
- Fixed lock screen behavior that exposed the desktop during display/resolution changes and system events (shutdown, reboot, suspend, logoff) when initiated from the lock screen.

## Resolved Issues

- Improved mouse acceleration configuration
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable mouse acceleration (only for new accel variant)`  |  `userinterface.mouse.enable_acceleration`  |  bool  |  *enabled* (default) / disabled  |
|  `Use new mouse accel variant`  |  `userinterface.mouse.use_new_accel_variant`  |  bool  |  enabled / *disabled* (default)  |

```
- Fixed an issue where users were unnecessarily prompted to enter a device encryption password.
- Fixed an issue where monitor changes, such as when adding or removing a docking station, could cause keyboard input to be lost in screen lock.
- Fixed focus behavior on the user field when AD login is configured. If the password is entered first while the user field is empty, pressing Enter now correctly shifts focus to the user field instead of starting the authentication process.
- Re-enabled log rotation

- **Smartcard**

	- Fixed memory leak in smartcard resource manager pcsc-lite.
	- Fixed handling of smartcard reader state changes in smartcard resource manager pcsc-lite.
	-Fixed smartcard reader detection in some cases.
	- Fixed smartcard redirection in IGEL Azure Virtual Desktop, IGEL Windows 365, IGEL Remote Desktop and IGEL Remote Desktop Web Access applications.

- **Audio**

	- Fixed headphone support on LG CL600 devices when a DisplayPort monitor with speakers is connected.

- **Hardware**

	- The DisplayPort Multistream (DP MST) hotplug quirk can now be disabled by the registry setting `x.xserver%.quirks.dp_mst_hotplug`
	  - Changed the default value of the registry setting, "default" is the same as "always" unless the quirk is not supported by the hardware.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Quirk to improve DP MST hotplug behaviour.`  |  `x.xserver%.quirks.dp_mst_hotplug`  |  [default][always][never]  |  *default*  |

```
	- Added optional workarounds to the DisplayPort Multistream (DP MST) hotplug quirk.
	  - These workarounds fix issues with black screens after hotplugging a display from a docking station.
	  - They can be enabled by the registry setting "x.xserver%.quirks.screen_stay_black"
	- Fixed missing WiFi firmware for HP EliteBook 6 G1i 16 and Dell Pro 16 Plus notebooks.

- **Remote Management**

	- Fixed license term handling so that the last day is now correctly included.
	- Fixed unreliability while applying remote settings.
	- Fixed aborting of a local command in case of disconnect from the UMS.
	- Fixed transferring of PKCS12 files as a "Common Certificate" or "SSL Certificate" file type.
	- Fixed UMS connection handling to be more robust when igelrmserver DNS entry is pointing to an incorrect UMS server.
	- Fixed an issue where the start button filename for CI customization could not contain spaces.
	- Fixed sync of locally made changes while registering in the UMS.
	- Fixed a sporadic unexpected stop of the remote management service during VM installation via the IGEL Managed Hypervisor App.

- **IGEL Desktop**

	- Fixed an issue where the IGEL Application Launcher and About window had a 5-second delay when the Avahi daemon (a CUPS prerequisite) was installed. The windows now load instantly.
	- Fixed display mirror group handling in the IGEL system tray.

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- **App Management**
	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
- **Setup Assistant**
	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **Dual Boot BC/DR (IGEL OS)**

	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-07-29 - [12.7.1+1](https://app.igel.com/app/base_system/12.7.1+1)

```
The new BUILD 12.7.1+1 for IGEL Workspace is ready.

These are the release notes published with that release:

Component Versions
```

-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1738822597           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.3-1igel1738566034            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1746535138     |
| Xorg X11 Server                           | 21.1.16-1igel1740721542          |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1716879255           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.46.6-1~deb12u1igel1739436979   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.0.20-dfsg-1+b1igel1730700800   |
| Virtualbox X11 Guest Utils                | 7.0.20-dfsg-1+b1igel1730700800   |
| Open VM Tools                             | 12.2.0-1+deb12u2                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u2                 |

```

Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.1

## Resolved Issues

- **Remote Management**
	- Improved detection of IGEL Managed Hypervisor in UMS.
	- Removed unsupported UMS functions related to IGEL Managed Hypervisor: wipe and re-image

## Known Issues

- In very rare cases all apps are lost afteros 12.7.2 an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (ma-------------------------------------------------------------------------------

| Components                                |                                  |
|-------------------------------------------|----------------------------------|
| MESA OpenGL Stack                         | 25.0.3-1igel1744090649           |
| VDPAU Library Version                     | 1.5-2                            |
| Graphics Driver INTEL                     | 2.99.917+git20210115-1igel1654609037     |
| Graphics Driver ATI/RADEON                | 22.0.0-1igel1704966675           |
| Graphics Driver ATI/AMDGPU                | 23.0.0-1igel1705669076           |
| Graphics Driver Nouveau (Nvidia Legacy)   | 1.0.18-1igel1739362211           |
| Graphics Driver VMware                    | 13.3.0-3igel1713934792           |
| Graphics Driver QXL (Spice)               | 0.1.6-1igel1687782644            |
| Graphics Driver FBDEV                     | 0.5.0-2igel1654609009            |
| Graphics Driver VESA                      | 2.6.0-2igel1739365508            |
| Input Driver Evdev                        | 2.11.0-1igel1738822597           |
| Input Driver Elographics                  | 1.4.3-1igel1678083379            |
| Input Driver Synaptics                    | 1.9.2-1+b1igel1683803726         |
| Input Driver VMMouse                      | 13.1.0-1ubuntu2igel1628499891    |
| Input Driver Wacom                        | 1.2.3-1igel1738566034            |
| Kernel                                    | 6.12.20 #mainline-lxos12-g1750914629     |
| Xorg X11 Server                           | 21.1.16-1.3igel1750654224        |
| Lightdm Graphical Login Manager           | 1.26.0-8igel1756470008           |
| XFCE4 Window Manager                      | 4.14.5-1~18.04igel1643191202     |
| ISC DHCP Client                           | 4.4.3-P1-2                       |
| ModemManager                              | 1.22.0-3+b2igel1731393568        |
| WebKit2Gtk                                | 2.46.6-1~deb12u1igel1739436979   |
| Python3                                   | 3.11.2                           |
| Virtualbox Guest Utils                    | 7.1.10-dfsg-1igel1749619644      |
| Virtualbox X11 Guest Utils                | 7.1.10-dfsg-1igel1749619644      |
| Open VM Tools                             | 12.2.0-1+deb12u3                 |
| Open VM Desktop Tools                     | 12.2.0-1+deb12u3                 |


Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.7.1

## New Features
- Implemented EU directive ErP Lot 6((EU) 2023/826): Added default power-management settings and a warning about increased energy consumption.
	|  Parameter  |  Registry   |  Range      |  Value      |
	| ------ | ------ | ------ | ------ |
	|  `System suspend on inactivity (battery mode)`  |  `system.power_management.system_standby.dc`  |  [After 1 min][After 2 mins][After 3 mins][After 5 mins][After 10 mins][After 15 mins][After 20 mins][After 25 mins][After 30 mins][After 45 mins][After 1 hour][After 2 hours][After 3 hours][After 4 hours][After 5 hours][After 6 hours][After 7 hours][After 8 hours][After 9 hours][After 10 hours][After 11 hours][After 12 hours][After 13 hours][After 14 hours][After 15 hours][After 16 hours][After 17 hours][After 18 hours][After 19 hours][After 20 hours][After 21 hours][After 22 hours][After 23 hours][After 24 hours][Never][Default]  |  *Default*  |
	|  `System suspend/shutdown on inactivity`  |  `system.power_management.system_standby.ac`  |  [After 1 min][After 2 mins][After 3 mins][After 5 mins][After 10 mins][After 15 mins][After 20 mins][After 25 mins][After 30 mins][After 45 mins][After 1 hour][After 2 hours][After 3 hours][After 4 hours][After 5 hours][After 6 hours][After 7 hours][After 8 hours][After 9 hours][After 10 hours][After 11 hours][After 12 hours][After 13 hours][After 14 hours][After 15 hours][After 16 hours][After 17 hours][After 18 hours][After 19 hours][After 20 hours][After 21 hours][After 22 hours][After 23 hours][After 24 hours][Never][Default]  |  *Default*  |
	 - For new installations and factory preloads, “Default” sets suspend/shutdown to 20 minutes of inactivity.
	 - Added a warning about increased energy consumption if system.power_management.system_standby.ac is not between 1 minute and 20 minutes.
- **Network**
	- Added support for permanently storing 802.1X authentication usernames and passwords in the IGEL keyring when credentials are left empty in Setup.
		|  Parameter  |  Registry   |  Range      |  Value      |
		| ------ | ------ | ------ | ------ |
		|  `Allow Saving Credentials`  |  `network.interfaces.ethernet.device%.ieee8021x.allow_saving_credentials`  |  [never][permanent]  |  *never*  |
		|  `Allow Saving Credentials`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.allow_saving_credentials`  |  [never][permanent]  |  *never*  |
- **Multimedia**
	- Added FFMPEG-based multimedia codecs, replacing the previous ones with no change in functionality.
	- Added GStreamer tools:
	  - gst-play-1.0
	  - gst-discoverer-1.0
- **Remote Management**
	- Added support for the `UMS-as-CA-Proxy` feature enabling TLS certificate enrollment via UMS from an external CA instance. Certificates are configured in the IGEL Setup at `Security > Certificates`.
		|  Parameter   |  Registry    |  Type        |  Value       |  Parameter  |  Registry  |  Type  |  Value  |
		| ------ | ------ | ------ | ------ | ------ | ------ | ------ | ------ |
		|  `Friendly Name`        |  `system.security.certs.cert%.friendly_name`              |  string                            |  *`Device certificate`*  |  `Show notifications to the user`  |  `system.security.certs.show_user_notifications`  |  bool  |  true  |
	- Added new DHCP options for igelrmserver-port, igelrmserver-auth and igelrmserver-ca-hash.
	- Added a parameter for dumping of settings data into the debugging protocol dump.
		|  Parameter       |  Registry        |  Value           |
		| ------ | ------ | ------ |
		|  `include vlist in protocol dump`  |  `debug.remotemanager.dump_vlist`                  |  enabled / **disabled** (default)    |
	- Added a downgrade lock of the base_system to a version older than 12.7.2 if the device lacks a valid Workspace Edition license.
- **Dual Boot BC/DR (IGEL OS)**
	- Added initial IGEL OS Dual Boot support, for BC/DR use cases.
- **IGEL Desktop**
	- Added tray icon support for OpenConnect VPN App.
	- Added support for display profiles. Different configurations of a monitor are stored / retrieved when used in different environments.

## Security Fixes
- Fixed atop security issue CVE-2025-31160.
- Fixed shadow security issues CVE-2023-4641 and CVE-2023-29383.
- Fixed open-vm-tools security issue CVE-2025-22247.
- Fixed systemd security issue CVE-2025-4598.
- Fixed network-manager security issue CVE-2024-6501.
- Fixed virtualbox security issues CVE-2025-30725, CVE-2025-30719, CVE-2025-30712, CVE-2025-21571, CVE-2025-21533, CVE-2024-21273, CVE-2024-21263, CVE-2024-21259, CVE-2024-21253 and CVE-2024-21248.
- Fixed openssh security issue CVE-2025-32728.
- Fixed openvpn security issue CVE-2025-2704.
- Fixed xorg-server security issues CVE-2025-49180, CVE-2025-49179, CVE-2025-49178, CVE-2025-49177, CVE-2025-49176, CVE-2025-49175 and CVE-2022-49737.
- Fixed gdk-pixbuf security issue CVE-2025-6199.
- Fixed gcc-12 security issue CVE-2023-4039.
- Fixed abseil security issue CVE-2025-0838.
- Fixed libavif security issues CVE-2025-48175 and CVE-2025-48174.
- Fixed libblockdev security issue CVE-2025-6019.
- Fixed libcap2 security issue CVE-2025-1390.
- Fixed ghostscript security issues CVE-2025-27836, CVE-2025-27835, CVE-2025-27834, CVE-2025-27833, CVE-2025-27832, CVE-2025-27831 and CVE-2025-27830.
- Fixed xz-utils security issue CVE-2025-31115.
- Fixed perl security issue CVE-2024-56406.
- Fixed poppler security issues CVE-2025-32365, CVE-2025-32364, CVE-2024-56378 and CVE-2023-34872.
- Fixed python3.11 security issues CVE-2025-1795 and CVE-2025-0938.
- Fixed openssl security issue CVE-2024-13176.
- Fixed libxslt security issues CVE-2025-24855 and CVE-2024-55549.
- Fixed net-tools security issue CVE-2025-46836.
- Fixed icu security issue CVE-2025-5222.
- Fixed libxml2 security issues CVE-2025-32415, CVE-2025-32414, CVE-2025-27113, CVE-2025-24928, CVE-2024-56171, CVE-2024-34459, CVE-2024-25062, CVE-2023-45322, CVE-2023-39615 and CVE-2022-49043.
- Fixed qtbase-opensource-src security issue CVE-2025-5455.
- Fixed jpeg-xl security issues CVE-2024-11498, CVE-2024-11403, CVE-2023-35790 and CVE-2023-0645.
- Fixed gst-plugins-bad1.0 security issue CVE-2025-6663.
- Fixed lock screen behavior that exposed the desktop during display/resolution changes and system events (shutdown, reboot, suspend, logoff) when initiated from the lock screen.

## Resolved Issues
- Improved mouse acceleration configuration
	|  Parameter  |  Registry   |  Type       |  Value      |
	| ------ | ------ | ------ | ------ |
	|  `Enable mouse acceleration (only for new accel variant)`  |  `userinterface.mouse.enable_acceleration`  |  bool  |  *enabled* (default) / disabled  |
	|  `Use new mouse accel variant`  |  `userinterface.mouse.use_new_accel_variant`  |  bool  |  enabled / *disabled* (default)  |
- Fixed an issue where users were unnecessarily prompted to enter a device encryption password.
- Fixed an issue where monitor changes, such as when adding or removing a docking station, could cause keyboard input to be lost in screen lock.
- Fixed focus behavior on the user field when AD login is configured. If the password is entered first while the user field is empty, pressing Enter now correctly shifts focus to the user field instead of starting the authentication process.
- Re-enabled log rotation
- **Smartcard**
	- Fixed memory leak in smartcard resource manager pcsc-lite.
	- Fixed handling of smartcard reader state changes in smartcard resource manager pcsc-lite.
	-Fixed smartcard reader detection in some cases.
	- Fixed smartcard redirection in IGEL Azure Virtual Desktop, IGEL Windows 365, IGEL Remote Desktop and IGEL Remote Desktop Web Access applications.
- **Audio**
	- Fixed headphone support on LG CL600 devices when a DisplayPort monitor with speakers is connected.
- **Hardware**
	- The DisplayPort Multistream (DP MST) hotplug quirk can now be disabled by the registry setting `x.xserver%.quirks.dp_mst_hotplug`
	  - Changed the default value of the registry setting, "default" is the same as "always" unless the quirk is not supported by the hardware.
		|  Parameter  |  Registry   |  Range      |  Value      |
		| ------ | ------ | ------ | ------ |
		|  `Quirk to improve DP MST hotplug behaviour.`  |  `x.xserver%.quirks.dp_mst_hotplug`  |  [default][always][never]  |  *default*  |
	- Added optional workarounds to the DisplayPort Multistream (DP MST) hotplug quirk.
	  - These workarounds fix issues with black screens after hotplugging a display from a docking station.
	  - They can be enabled by the registry setting "x.xserver%.quirks.screen_stay_black"
	- Fixed missing WiFi firmware for HP EliteBook 6 G1i 16 and Dell Pro 16 Plus notebooks.
- **Remote Management**
	- Fixed license term handling so that the last day is now correctly included.
	- Fixed unreliability while applying remote settings.
	- Fixed aborting of a local command in case of disconnect from the UMS.
	- Fixed transferring of PKCS12 files as a "Common Certificate" or "SSL Certificate" file type.
	- Fixed UMS connection handling to be more robust when igelrmserver DNS entry is pointing to an incorrect UMS server.
	- Fixed an issue where the start button filename for CI customization could not contain spaces.
	- Fixed sync of locally made changes while registering in the UMS.
	- Fixed a sporadic unexpected stop of the remote management service during VM installation via the IGEL Managed Hypervisor App.
- **IGEL Desktop**
	- Fixed an issue where the IGEL Application Launcher and About window had a 5-second delay when the Avahi daemon (a CUPS prerequisite) was installed. The windows now load instantly.
	- Fixed display mirror group handling in the IGEL system tray.

## Known Issues
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- **App Management**
	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.
- **Chromium**
	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.
- **Network**
	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.
- **WiFi**
	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.
- **HID**
	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
- **Setup Assistant**
	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).
- **Audio**
	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
		|  Parameter  |  Registry   |  Range      |  Value      |
		| ------ | ------ | ------ | ------ |
		|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |
	- The Audio Tray App may incorrectly display a plugged-in Audio-Jack-Headset as Built-in Audio / HDMI / DiplayPort instead of the correct headset name. Audio and Microphone functionality would still work correctly.
- **Multimedia**
	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)
- **Hardware**
	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.
- **Dual Boot BC/DR (IGEL OS)**
	- The IGEL Dual Boot menu sometimes does not accurately reflect the presence of a UD-Pocket:
	  - If the "fast boot" BIOS option is turned on for HP devices, the state won't be updated between reboots. Turning off "fast boot" provides accurate detection.
	  - The boot loader doesn't currently detect UD Pockets on Lenovo devices. Using the Lenovo boot menu (F12) allows booting from UD Pockets directly but the "fast boot" BIOS option also interfere with the detection of USB boot devices.
- **IGEL Desktop**
	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.
- **Licensing**
	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
	- Endpoints that have a Starter License but no Workspace Edition license will not receive device settings or app management from UMS if add-on licenses are installed.
	Workaround: Either remove the add-on licenses or assign a valid Workspace Edition (or Workspace Edition Demo) license.
- **Mobile Broadband**
	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
ybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-06-25 - [12.7.1](https://app.igel.com/app/base_system/12.7.1)

```
The new BUILD 12.7.1 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.7.0

## New Features

- Added accessiblity features.
  - Mouse control via numpad: Usage of numeric keypad to move the mouse. Press "5" on the numpad for left-clicks and "Shift+5" for right-clicks.
  - Disable repeating keys: When enabled, holding down a key will register only a single event.
  - Sticky keys: Allows modifier keys (e.g., Shift, Ctrl) and regular keys to be pressed one after another and still be recognized as a combined input.
  - Slow keys: Adds a delay before a keypress is registered. The key must be held down for a set duration to be recognized..
  - Bounce keys: Helps ignore unintentional repeated keypresses by filtering out rapid duplicates.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Mouse pointer size`  |  `windowmanager.a11y.mouse.pointersize`  |  integer  |  24 *Default*  |
|  `Use numpad to move mouse`  |  `windowmanager.a11y.keyboard.usekeyboardmouse`  |  bool  |  enabled / *disabled* (default)  |
|  `Repeat keys`  |  `windowmanager.a11y.keyboard.repeatkeys`  |  bool  |  *enabled* (default) / disabled  |
|  `Sticky keys`  |  `windowmanager.a11y.keyboard.stickykeys`  |  bool  |  enabled / *disabled* (default)  |
|  `Slow keys`  |  `windowmanager.a11y.keyboard.slowkeys`  |  bool  |  enabled / *disabled* (default)  |
|  `Slow keys input delay`  |  `windowmanager.a11y.keyboard.slowkeysinputdelay`  |  integer  |  300 *Default*  |
|  `Bounce keys`  |  `windowmanager.a11y.keyboard.bouncekeys`  |  bool  |  enabled / *disabled* (default)  |

```
- Fixed HP BIOS Tools app compatibility with kernel lockdown. This fix applies to the following HP Thin Client models:
  - HP t540 Thin Client
  - HP t640 Thin Client
  - HP Pro t550 Thin Client
  - HP Elite t655 Thin Client
  - HP t740 Thin Client
  - HP Elite t755 Thin Client

- **Network**

	- Added registry keys for verifying server certificate during 802.1x authentication. The following parameters are listed for wireless interfaces `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.*`. While only wireless parameters are explicitly listed, the same functionality also applies to wired interfaces using `network.interfaces.ethernet.device%.ieee8021x.*`.
		- List of strings separated by ";" to be matched against altSubjectName of the certificate presented by the authentication server, for example DNS:server.example.com
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Subject alternative matches`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.altsubject_matches`  |  string  |  empty *Default*  |

```
		- List of FQDNs separated by ";" to be matched against the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Domain match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.domain_match`  |  string  |  empty *Default*  |

```
		- List of FQDN suffixes separated by ";" to be matched against dNSName elements of the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Domain suffix match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.domain_suffix_match`  |  string  |  empty *Default*  |

```
		- Substring to be matched against the subject of the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Subject match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.subject_match`  |  string  |  empty *Default*  |

```
		- List of strings separated by ";" to be matched against altSubjectName of the certificate presented by the authentication server.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 alternative subject matches`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_altsubject_matches`  |  string  |  empty *Default*  |

```
		- List of FQDNs separated by ";" to be matched against the certificate presented by the authentication server during the inner "phase 2" authentication.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 Domain match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_domain_match`  |  string  |  empty *Default*  |

```
		- List of FQDN suffixes separated by ";" to be matched against dNSName elements of the certificate presented by the authentication server during the inner "phase 2" authentication.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 Domain suffix match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_domain_suffix_match`  |  string  |  empty *Default*  |

```
		- Substring to be matched against the subject of the certificate presented by the authentication server during the inner "phase 2" authentication.
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Phase 2 Subject match`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.phase2_subject_match`  |  string  |  empty *Default*  |

```
	- SCEP: Added support for Kerberos authentication in SCEP NDES challenge password retrieval - by adjusting the following registry key. By default, NTLM is used. To enable Kerberos authentication, the following conditions must be met: Security->Active Directory/Kerberos must be enabled and potentially one of the Domain slots must be configured.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Authentication`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.auth`  |  [NTLM][Kerberos]  |  *NTLM*  |

```
	- SCEP:
		- Added UPN (Microsoft User Principal Name) to the range of values accepted by network.scepclient.cert%.subjectaltname_type. Previously, only 'DNS name as UPN (auto)' was available.
		- Added support for up to 4 additional subject alt names in the CSR. This is accomplished via the following added registry keys where N refers to a slot number in the range {1, 2, 3 ,4}. The slot is ignored if  network.scepclient.cert%.subjectaltnametype_otherN is none. Otherwise, the meaning is the same as for the traditional keys without _otherN in the name.
```

|  Parameter  |  Registry   |  Range      |  Value      |  Type       |
| ------ | ------ | ------ | ------ | ------ |
|  CommonName/SubjectAltName Suffix (+N)  |  network.scepclient.cert%.subjectaltname_otherN_suffix  |  [none][dot + DNS domain (auto)]  |  **  |  string  |
|  Type of CommonName/SubjectAltName (+N)  |  network.scepclient.cert%.subjectaltname_otherN_type  |  [None][IP address][DNS name][IP address (auto)][DNS name (auto)][Email address][DNS name as UPN (auto)][UPN]  |  None  |  |
|  CommonName/SubjectAltName (+N)  |  network.scepclient.cert%.subjectaltname_otherN  |  |  empty Default  |  string  |

```

- **WiFi**

	- Changed: WPA2 Enterprise and WPA3 Enterprise are now grouped under a single configuration option: WPA2/WPA3 Enterprise
	- Added support for WPA3 Enterprise B192 to allow connections to WPA3 Enterprise with 192-bit mode (00-0F-AC:12 cipher suite, GCMP-256 pairwise cipher and required PMF)
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Network authentication`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.type`  |  [WPA Personal][WPA Enterprise][WPA2 Personal][WPA2/WPA3 Enterprise][WPA3 Personal][WPA3 Enterprise B192]  |  *WPA2 Personal*  |

```

- **Driver**

	- Added asix_thirdparty driver to get some fibre USB ethernet adapter to work - this driver can be activated via the following registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Use thirdparty asix kernel module.`  |  `network.drivers.asix.prefer_thirdparty`  |  [Auto][Yes][No]  |  *Auto*  |

```

- **Hardware**

	- Added hardware support for Lenovo M625q.
	- Added hardware support for Dell Optiplex 3000 with CPU “Intel® Pentium® Silver Processor N6005”.

- **Remote Management**

	- Added downgrade limit - The base_system app can no longer be downgraded to versions older than 12.7.0. This restriction applies to IGEL UD Pocket devices and endpoints with Secure Boot enabled. In such cases, downgrade attempts to versions prior to 12.7.0 will be refused to maintain system integrity and boot security.

- **IGEL Desktop**

	- Added registry parameter to enable alphanumerical sorting of desktop icons.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Sort Desktop icons`  |  `windowmanager.defaulttheme.icon_sort`  |  [Default][Alphanumeric]  |  *Default*  |

```

## Security Fixes

- Fixed ISN 2025-24: Command Execution in IGEL OS.

## Resolved Issues

- Old EFI entries referencing windows will be ignored in case the \EFI\Windows folder does no longer exist on the referenced partition.
- Fixed: Touchpad re-enabled itself despite being deactivated in the settings.
- Fixed application launcher in restart mode. It no longer starts additional instances when configuration changes occur.
- Fixed creation of /etc/machine-id, which is needed for systemd timers using FixedRandomDelay. This fix resolves an issue where custom cronJob/systemd timers triggered with identical delays accross multiple IGEL OS endpoints. Timers now behave as expected with randomized delays per device.
- Switched to standard utility xkbset for managing keyboard accessibility features.

- **CUPS Printing**

	- Fixed usage of gutenprint printer drivers by removing them from the base system. These drivers are already included in the CUPS Printing app and cannot be provided in both locations.

- **Hardware**

	- Fixed issues related to MST (Multi-Stream Transport) docking stations.
	- Fixed: Rare issue where assigning a predictable network interface name to an Ethernet interface failed due to excessive name length. As a result, the interface was not automatically configured.

- **IGEL Desktop**

	- Fixed screens stay black after hotplug of USB-C dockingstations.

## Known Issues

- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- Downgrades to versions prior to 12.7.0 are possible - despite the implemented downgrade limit - via the Local App Portal or using igelpkgctl through local terminal. In UMS-managed environments, disabling the Local App Portal is recommended to ensure version control. If the older shim bootloader signature (in 12.6.1 PR1 or earlier) is revoked and Secure Boot is enabled, the device may become unbootable. Verify boot compatibility before downgrading.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-06-04 - [12.7.0](https://app.igel.com/app/base_system/12.7.0)

```
The new BUILD 12.7.0 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.6.0

## New Features

- Removed Evince PDF / document viewer from IGEL OS base system - which is now available as a standalone app.
- Updated boot chain with
	- New SHIM 15.8, signed by Microsoft
	- New GRUB 2.12
- Added: The new secure boot chain also includes Kernel lockdown patches, meaning that all modules must now be signed.
- Changed update parameter to enhance control over management of assigned apps.. Registry keys were kept to to maintain backward compatibility.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Show download progress notification`  |  `update.show_download_progress`  |  bool  |  *true*/false |
|  `Action on app assignment`  |  `update.autoactivate_future_config`  |  range  |  [*Download and activate*][Download][Nothing]  |
|  `Action on app activation`  |  `update.reboot_without_user_interaction`  |  range  |  [*Ask*][Reboot][Nothing]  |

```
- Changed and improved local jobs feature, formerly known as cron job (RTCwake is experimental)
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `If the hw supports it, if this is mark the system will boot up to trigger the action` |  `system.cron.cronjob%.wake_system_on_boot` |  bool  |  *true*/false  |
|  `Job name use for reference` |  `system.cron.cronjob%.name` |  <string>  |  <>  |
|  `Set the user that will run the systemd timer`  |  `system.cron.cronjob%.user` |  range <string>  |  [*root*][user]  |
|  `Set the type of the systemd service that will run the job` |  `system.cron.cronjob%.type` |  range <string>  |  [*custom*][update]  |
|  `Set the command that will be executed at the service timer, if update is defined, the default task of pospone update will be use` |  `system.cron.cronjob%.command` |  string  |  <>  |
|  `Set when the systemd timer needs to be execute in calendar time form. For more information https://manpages.debian.org/buster/systemd/systemd.time.7.en.html` |  `system.cron.cronjob%.calendar_time` |  string  |  <>  |
|  `Set the a random time offset if desire. If not defined it is not use` |  `system.cron.cronjob%.offset` |  string  |  <>  |

```
- Added UMS as Identity Broker for authentication. AD authentication is redirected via UMS protocol to authenticate users against Active Directory. Requires UMS 12.07.100 or later.
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security>Logon>UMS as Identity Broker | `Login with UMS as Identity Broker` | auth.login.igelums | **disabled**/enabled |
| Security>Logon>UMS as Identity Broker | `Skip UMS as Identity Broker login if UMS server is unavailable` | auth.ums.skipifunavailable | **disabled**/enabled |

```
- Added support for Swedish and Portuguese user interface.
- Updated German, French, Spanish, Italian and Dutch translations.
- Added support for French, Spanish, Portuguese, Italian, Dutch and Swedish translations in Setup Assistant.
- Updated kernel to version 6.12 LTS (6.12.20).
	- The new secure boot chain also includes Kernel lockdown patches, meaning that all modules must now be signed.
	- In the future, the optional kernel modules will be integrated into the base kernel, replacing the optional-kernel-modules app.
- Removed OMX support from system (used for video encoding/decoding), as it is not longer supported with newer Mesa versions.
- Added basic support of Japanese keyboard input methods (mozc). Enable using following parameters:
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| User Interface>Input>Keyboard>Input Methods | `Keyboard input methods (experimental)` | userinterface.keyboard.ibus.enable | **disabled**/enabled |
| User Interface>Input>Keyboard>Input Methods>Methods | `Japanese - Mozc` | userinterface.keyboard.ibus.general.preload-engine-mozc-jp | **disabled**/enabled |

```
- Updated End User License Agreement (EULA) to the February 2025 version.
- Added "No Tofu CJK" fonts supporting e.g. Japanese.
- **Network**
	- Added possibility for assigning an Ethernet device as a slave to a bridge device
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Bridge`  |  `network.interfaces.ethernet.device%.bridge`  |  [] [own]  |    |

```
	  - Currently, only the "own" mode is supported. This creates a bridge with the associated Ethernet device (instance of network.interfaces.ethernet.device%) as its sole slave. Additional slave devices can be added separately.

- **WiFi**

	- Added support for WiFi module of ATrust mt183W.
	- Added newer Realtek WiFi drivers, along with corresponding configuration.
	- Added Realtek WiFi drivers for 8852bu and 8852cu devices.
	- Added new registry keys to configure used driver:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Use 8821cu driver instead of rtw_8821cu for WLAN.`  |  `network.drivers.realtek.use_8821cu`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8812au driver instead of rtw_8812au for WLAN.`  |  `network.drivers.realtek.use_8812au`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8814au driver instead of rtw_8814au for WLAN.`  |  `network.drivers.realtek.use_8814au`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8821au driver instead of rtw_8821au for WLAN.`  |  `network.drivers.realtek.use_8821au`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8821ce driver instead of rtw_8821ce for WLAN.`  |  `network.drivers.realtek.use_8821ce`  |  [Auto][Yes][No]  |  *Auto*  |

```
	- Added registry key for controlling kernel parameters arp_evict_nocarrier and ndisc_evict_nocarrier for WiFi with WPA Supplicant. The default "1" leaves the traditional behaviour unchanged, i.e. the respective tables are evicted particularly during roaming. "0" results in quicker resumption of sending packets after roaming, but it also leads to some packet loss.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `ARP/NDP evict on no-carrier`  |  `network.interfaces.wirelesslan.device0.arp_ndisc_evict_nocarrier`  |  [0][1]  |  *1*  |

```
	- Added registry keys for restricting frequencies used by WPA Supplicant (see the WPA Supplicant documentation regarding the network-specific settings freq_list and scan_freq). In IGEL OS, the settings affect all configured WiFi´s - these may be useful to improve roaming behavior.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `List of frequencies to scan` | `network.interfaces.wirelesslan.device0.scan_freq` | string | empty *Default* |
| `List of allowed frequencies` | `network.interfaces.wirelesslan.device0.freq_list` | string | empty *Default* |

```
	- The default of the following registry keys has been changed from "Default" to "Automatic". It is still the case that "Automatic" means no restriction on the ciphers used and "Default" means CCMP for WPA2 and TKIP for (old industry-standard) WPA. With this change connecting to old access points is more likely to succeed.
	- If the previous "Default" shall be enforced, it must be done in the setup individually for the affected WiFi configurations. This applies not only to newly created configurations but also to those created earlier.
	- The OS12 setup assistant has always explicitly configured "Automatic".
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Data encryption (broadcast/multicast)`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.group_cipher`  |  [Default][TKIP][AES (CCMP)][AES (CCMP) + TKIP][Automatic]  |  *Automatic*  |
|  `Data encryption`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.pairwise_cipher`  |  [Default][TKIP][AES (CCMP)][AES (CCMP) + TKIP][Automatic]  |  *Automatic*  |

```

- **Audio**

	- Updated audio daemon pipewire to version 1.2.7, wireplumber to version 0.5.7

- **Multimedia**

	- Updated Fluendo multimedia codecs to the following version:
	  - gst-fluendo-aacdec to version 1.0.8
	  - gst-fluendo-h264dec to version 1.0.11
	  - gst-fluendo-hwvadec to version 2.0.6

- **Hardware**

	- Added hardware support for Pepperl+Fuchs BTC24
	- Added hardware support for Pepperl+Fuchs BTC22
	- Added hardware support for the Pepperl & Fuchs dual-mode Bluetooth and WiFi module LM812.
	- Added a new hotkey for Lenovo laptops: Ctrl + Fn + ★ (F12) now launches the default web browser, or, if one is already open, moves the cursor to the address bar for instant URL entry.
	- Added hardware support for Lenovo M70q Gen 6.
	- Added support for new IGEL Business Continuity USB Boot devices - Type A (BC2-LX) and Type C (BC3-LX).
	  - Due to incompatibility a downgrade to IGEL OS base system versions before 12.6.1 PR 1 is not possible.

- **Remote Management**

	- Added support for IGEL Asset Inventory Tracking (AIT). Requires UMS 12.08.100 or later.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Remote Management > Options | `Enable IGEL Asset Inventory Tracking (AIT)` | `system.remotemanager.ait.enable`  | bool | *enabled* (default) / disabled |
| System > Remote Management > Options | `AIT events delay (secs)` | `system.remotemanager.ait.delay` | integer | 6 |

```
	- Added support for backup and restore VM command.
	- Added reporting of host's RAM and CPUs used in a virtual machine which is managed by IMH.
	- Added parameter to configure connection priority of the igelrmserver when connecting to the UMS.
```

|  IGEL Setup  |  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ | ------ |
|  System > Remote Management > Options  |  `Use "igelrmserver" as fallback`  |  `system.remotemanager.igelrmserver.as_fallback`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added option to control whether to wait for (applying) remote settings before starting sessions.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Remote Management > Options | `Delay session start at boot time in order to apply new UMS settings` | `userinterface.sessions.wait-for-ums-config` | bool | enabled / *disabled* (default) |
| System > Remote Management > Options | `Timeout` | `userinterface.sessions.wait-for-ums-config-timeout` | integer | 10 |

```
	- Adjusted display names of officially supported endpoints:
		- DELL WYSE 5070 THIN CLIENT
		- DELL OPTIPLEX 3000 THIN CLIENT
		- ELO I2
		- HP Elite mt645 G7 Mobile Thin Client
		- HP Elite t655 Thin Client
		- HP Elite mt645 G8 Mobile Thin Client
		- HP Pro mt440 G3 Mobile Thin Client
		- HP t640 Thin Client
		- HP t540 Thin Client
		- HP Pro t550 Thin Client
		- HP Elite t755 Thin Client
		- HP Elite t660 Thin Client
		- IGEL H860C
		- IGEL M350C
		- Lenovo ThinkPad L14 Gen4 (AMD)
		- Lenovo ThinkPad L14 Gen4 (Intel)
		- Lenovo ThinkPad L15 Gen4 (AMD)
		- Lenovo ThinkPad L15 Gen4 (Intel)
		- Lenovo ThinkPad L14 Gen3 (Intel)
		- Lenovo ThinkPad L14 Gen3 (AMD)
		- Lenovo K14 Gen1 (Intel)
		- Lenovo K14 Gen1 (AMD)
		- Lenovo ThinkCentre M75q Gen2
		- Lenovo ThinkCentre M70q Gen3
		- Lenovo ThinkEdge SE10
		- Lenovo ThinkCentre Neo50q Gen4
		- Lenovo ThinkStation P3 Tiny
		- Lenovo ThinkPad L13 Gen4 (Intel)
		- Lenovo ThinkPad L13 Gen4 (AMD)
		- Lenovo ThinkPad L13 Gen5 (Intel)
		- Lenovo ThinkPad L14 Gen5 (Intel)
		- Lenovo ThinkPad L14 Gen5 (AMD)
		- Lenovo ThinkPad L16 Gen1 (AMD)
		- Lenovo ThinkPad L16 Gen1 (Intel)
		- Lenovo ThinkCentre M75q Gen5
		- Lenovo ThinkCentre M70q Gen5
		- LG 34CN65x series
		- LG 24CN65x series
		- LG CQ60x series
		- LG 24CQ65x series
		- LG CL600
		- LG 34CN65x series
		- LG 24CR67x series
		- LG 27CQ65x series
		- LG 34CR65x series
		- LG gram 14ZT90R
		- LG gram 15ZT90R
		- LG gram 17ZT90R
		- SINA Workstation S
		- Pepperl+Fuchs BTC22
		- Pepperl+Fuchs BTC24
	- Added the complete data store of the remote management agent to the device logs bundle requested by the UMS.

- **IGEL Desktop**

	- Added a new generic form dialog framework. A detailed documentation (how to use) will be provided via IGEL Knowledge Base.
		 - OpenVPN authentication dialog uses now the newly designed dialog framework.
	- Added new hotkey to enable logoff with a keybinding:
```

|  Parameter  |  Registry   |  Type       |  Value  |
| ------ | ------ | ------ | ------ |
|  `key for hotkey`  |  `sessions.wmcommands16.hotkeymodifier`  |  `range`  |  `Ctrl` (default)  |
|  `enable hotkey`  |  `sessions.wmcommands16.usehotkey`  |  `bool`  |  true/*false* (default)  |
|  `key for hotkey`  |  `sessions.wmcommands16.hotkey`  |  `string`  |  "l" (default)  |

```
- **Licensing**

	- Added support for add-on license "IGEL MANAGED HYPERVISOR"

## Security Fixes

- Fixed some unencrypted legacy parameters which were used as fallback for passwords. The following parameters were removed:
	  - custom_partition.source%.password
	  - network.interfaces.wirelesslan.device0.wpa.passphrase
	  - network.interfaces.wirelesslan.device0.alt_ssid%.wpa.passphrase
- Fixed gtk+3.0 security issue CVE-2024-6655.
- Fixed ffmpeg security issues CVE-2024-7272 and CVE-2024-7055.
- Fixed opensc security issues CVE-2024-8443, CVE-2024-45620, CVE-2024-45619, CVE-2024-45618, CVE-2024-45617, CVE-2024-45616 and CVE-2024-45615.
- Fixed webkit2gtk security issues CVE-2024-54534, CVE-2024-54508, CVE-2024-54505, CVE-2024-54502, CVE-2024-54479, CVE-2024-44309 and CVE-2024-44308.
- Fixed libsoup2.4 security issues CVE-2024-52532, CVE-2024-52531 and CVE-2024-52530.
- Fixed setuptools security issue CVE-2024-6345.
- Fixed avahi security issues CVE-2023-38473, CVE-2023-38472, CVE-2023-38471, CVE-2023-38470 and CVE-2023-38469.
- Fixed glib2.0 security issue CVE-2024-52533.
- Fixed texlive-bin security issue CVE-2024-25262.
- Fixed python3.11 security issues CVE-2024-9287, CVE-2024-7592, CVE-2024-6923, CVE-2024-11168 and CVE-2023-27043.
- Fixed tiff security issues CVE-2024-7006, CVE-2023-52356, CVE-2023-3618, CVE-2023-2908, CVE-2023-26966, CVE-2023-26965 and CVE-2023-25433.
- Fixed dnsmasq security issues CVE-2023-50868, CVE-2023-50387 and CVE-2023-28450.
- Fixed qemu security issue CVE-2024-7409.
- Fixed python-urllib3 security issues CVE-2024-37891, CVE-2023-45803 and CVE-2023-43804.
- Fixed rsync security issues CVE-2024-12747, CVE-2024-12088, CVE-2024-12087, CVE-2024-12086, CVE-2024-12085 and CVE-2024-12084.
- Fixed openjpeg2 security issues CVE-2024-56827, CVE-2024-56826, CVE-2023-39327 and CVE-2021-3575.
- Fixed bind9 security issues CVE-2024-12705 and CVE-2024-11187.
- Fixed pam-pkcs11 security issues CVE-2025-24531 and CVE-2025-24032.
- Fixed libtasn1-6 security issue CVE-2024-12133.
- Fixed gnutls28 security issues CVE-2024-12243 and CVE-2024-12133.
- Fixed openssh security issues CVE-2025-26466 and CVE-2025-26465.
- Fixed openssl security issues CVE-2024-9143 and CVE-2024-13176.
- Fixed xorg-server security issues CVE-2025-26601, CVE-2025-26600, CVE-2025-26599, CVE-2025-26598, CVE-2025-26597, CVE-2025-26596, CVE-2025-26595 and CVE-2025-26594.
- Fixed vim security issues CVE-2024-47814, CVE-2024-43802, CVE-2024-22667, CVE-2023-5344, CVE-2023-4781, CVE-2023-4752, CVE-2023-4738 and CVE-2023-2610.
- Fixed glibc security issue CVE-2025-0395.
- Fixed curl security issues CVE-2025-0167, CVE-2024-9681 and CVE-2024-11053.
- Fixed wget security issue CVE-2024-38428.
- Fixed freetype security issue CVE-2025-27363.
- Fixed webkit2gtk security issues CVE-2024-44308 and CVE-2024-44309
- Fixed webkit2gtk security issues CVE-2025-24162, CVE-2025-24158, CVE-2025-24150, CVE-2025-24143, CVE-2024-54658, CVE-2024-54543, CVE-2024-54534, CVE-2024-54508, CVE-2024-54505, CVE-2024-54502, CVE-2024-54479, CVE-2024-44309, CVE-2024-44308 and CVE-2024-27856.
- Fixed glibc security issue CVE-2025-4802.
- **WiFi**
	- Fixed a critical issue in the regulatory domain configuration, preventing potential privilege escalation and incorrect log entries.

## Resolved Issues

- Fixed: Entering a wrong device encryption password does not lead to an internal error anymore.
- Fixed sporadic file loss or corruption in writable partition /wfs.
- Fixed displaying of custom boot splash on AMD platforms.
- Removed the help menu from Network Tools, as there are no help databases anyway
- Removed broken symlink /var/log/README
- Fixed Safely Remove Hardware tool
- Fixed modification time of files in writable partition /wfs after reboot.
- Fixed issues caused by large applications affecting system stability.
- Fixed an intermittent issue that occasionally disabled remote logging.
- Fixed a race condition in the notification system that caused high CPU usage.
- Fixed errors in failsafe boot.
- Fixed /wfs instabilities:
  - Fixed folder could be incorrectly replaced by a file.
  - Fixed /wfs/rfkill folder was not created properly.
- Fixed tcpdump debug option.
- Adapt logrotate.d to ownership of the files in /var/log/

- **App Management**

	- Fixed app installation with ipkg file on command line were removed after the next UMS connection.
	- Fixed EULA being prompted during multistage updates.

- **Network**

	- Fixed boot failure into desktop when no network connection is established.

- **WiFi**

	- Fixed captive portal pages that required opening a new browser window were not handled correctly.
	- Fixed not possible Wi-Fi connection after entering an incorrect password once.

- **Smartcard**

	- Fixed smartcard resource manager (pcsc-lite) to enable seamless smartcard usage in IGEL AVD, IGEL Remote Desktop, and IGEL Windows 365 sessions.
	- Fixed smartcard resource manager pcsc-lite, ensuring proper smartcard functionality with applications inside AVD, Remote Desktop, and Windows 365 sessions, particularly after reconnection.
	- Added evaluation of environment variable PCSCLITE_STATUS_CHANGE_MAX_TIMEOUT in milliseconds which limits blocking of SCardGetStatusChange in smart card resource manager pcsc-lite. This helps to speed up some particular applications, e.g. Belgian eID Viewer reading cards inside AVD, CPC, RDP and RD Web Access sessions.

- **HID**

	- Fixed sporadic keyboard input problems in local login mask.
	- Fixed usage of base keyboard layouts instead of English for keyboard input methods.
	- Fixed hotkey functionality for switching to next keyboard input method.
	- Fixed keyboard input with Japanese layout.

- **Setup Assistant**

	- Fixed wrongly calculated positioning of UI-elements on high-resolution monitors

- **Audio**

	- Added paramter to ignore any decibel information provided by the ALSA drivers in case the information is incorrect:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Ignore dB`  |  `multimedia.pulseaudio.daemon.ignore-db`  |  bool  |  enabled / *disabled* (default)  |

```
	- Improved default output device selection
	- Fixed showing non-existent internal microphone on Lenovo M75q.
	- Added a new parameter to disable node suspend in pipewire after 5 seconds:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Disable node suspend`  |  `multimedia.pipewire.wireplumber.disable-node-suspend`  |  bool  |  enabled / *disabled* (default)  |

```
	- Fixed problems applying pipewire / pulseaudio changes when admin password is set.
	- Fixed TRRS headset on LG 24CN650

- **Multimedia**

	- Fixed window distortions when playing videos on INTEL Meteor Lake chipsets in Parole Media Player.
	- Fixed memory leak when playing videos.

- **Hardware**

	- Fixed USB on Lenovo v155-15 laptop.
	- Fixed volume slider for:
		  - Poly Savi 8200
		  - Poly Savi 8400
	- The "About" page and the OSC installer show the correct device type and product id for the LG 24CN65x series.
	- The "About" page and the OSC installer show the correct device type and product id for the LG 34CN65x series.
	- Updated fwupd to version 2.0.7-1

- **Remote Management**

	- Fixed file installation - now the files are removed if the post-install action has failed.
	- Fixed retrieving name of the device hardware.
	- Fixed merging of received remote settings - now user related runtime instances of configuration templates are still remaining after merging of remote settings.
	- Fixed enumeration of BT devices which have been paired during the runtime of the IGEL OS.
	- Fixed start delay of the remote management during boot in devices with uninitialized unit id.
	- Fixed ensuring of user permissions for wallpaper files.

- **IGEL Desktop**

	- Fixed login screen and screen lock to show exactly one login mask after connecting additional monitors
	- Fixed visibility of Kerberos login extension input fields.
	- Fixed configuration of custom wallpaper on additional monitors if they must follow configuration for the first monitor.
	- Fixed position of login mask on login screen and screen lock after resume from suspend.
	- Fixed an issue where the taskbar overlapped with parts of the login screen on certain multi-monitor and multi-resolution setups.

- **Licensing**

	- Fixed licensing issue where endpoints appeared unlicensed after suspend.

- **Mobile Broadband**

	- Made disabling of LTE devices more reliable before suspending the system.

## Known Issues

- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.
- **App Management**
	- The "Download only" mode after app assignment via UMS, which requires a separate activation step, is not functional in this release. A fix is planned for the next base system (rolling) release.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```
- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **App Bios Hp**

	- Due to new Secure Boot requirements (kernel lock-down enabled), the HP-BIOS-Tools app currently does not support the following HP Thin Clients:
		- HP t540 Thin Client
		- HP t640 Thin Client
		- HP Pro t550 Thin Client
		- HP Elite t655 Thin Client
		- HP t740 Thin Client
		- HP Elite t755 Thin Client

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```
----

## 2025-03-25 - [12.6.1](https://app.igel.com/app/base_system/12.6.1)

```
The new BUILD 12.6.1 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.6.0

## New Features

- Removed Evince PDF / document viewer from IGEL OS base system - which is now available as a standalone app.
- Updated boot chain with
	- New SHIM 15.8, signed by Microsoft
	- New GRUB 2.12
- Added: The new secure boot chain also includes Kernel lockdown patches, meaning that all modules must now be signed.
- Changed update parameter to enhance control over management of assigned apps.. Registry keys were kept to to maintain backward compatibility.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Show download progress notification`  |  `update.show_download_progress`  |  bool  |  *true*/false |
|  `Action on app assignment`  |  `update.autoactivate_future_config`  |  range  |  [*Download and activate*][Download][Nothing]  |
|  `Action on app activation`  |  `update.reboot_without_user_interaction`  |  range  |  [*Ask*][Reboot][Nothing]  |

```
- Changed and improved local jobs feature, formerly known as cron job (RTCwake is experimental)
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `If the hw supports it, if this is mark the system will boot up to trigger the action` |  `system.cron.cronjob%.wake_system_on_boot` |  bool  |  *true*/false  |
|  `Job name use for reference` |  `system.cron.cronjob%.name` |  <string>  |  <>  |
|  `Set the user that will run the systemd timer`  |  `system.cron.cronjob%.user` |  range <string>  |  [*root*][user]  |
|  `Set the type of the systemd service that will run the job` |  `system.cron.cronjob%.type` |  range <string>  |  [*custom*][update]  |
|  `Set the command that will be executed at the service timer, if update is defined, the default task of pospone update will be use` |  `system.cron.cronjob%.command` |  string  |  <>  |
|  `Set when the systemd timer needs to be execute in calendar time form. For more information https://manpages.debian.org/buster/systemd/systemd.time.7.en.html` |  `system.cron.cronjob%.calendar_time` |  string  |  <>  |
|  `Set the a random time offset if desire. If not defined it is not use` |  `system.cron.cronjob%.offset` |  string  |  <>  |

```
- Added UMS as Identity Broker for authentication. AD authentication is redirected via UMS protocol to authenticate users against Active Directory. Requires UMS 12.07.100 or later.
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security>Logon>UMS as Identity Broker | `Login with UMS as Identity Broker` | auth.login.igelums | **disabled**/enabled |
| Security>Logon>UMS as Identity Broker | `Skip UMS as Identity Broker login if UMS server is unavailable` | auth.ums.skipifunavailable | **disabled**/enabled |

```
- Added support for Swedish and Portuguese user interface.
- Updated German, French, Spanish, Italian and Dutch translations.
- Added support for French, Spanish, Portuguese, Italian, Dutch and Swedish translations in Setup Assistant.
- Updated kernel to version 6.12 LTS (6.12.20).
	- The new secure boot chain also includes Kernel lockdown patches, meaning that all modules must now be signed.
	- In the future, the optional kernel modules will be integrated into the base kernel, replacing the optional-kernel-modules app.
- Removed OMX support from system (used for video encoding/decoding), as it is not longer supported with newer Mesa versions.
- Added basic support of Japanese keyboard input methods (mozc). Enable using following parameters:
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| User Interface>Input>Keyboard>Input Methods | `Keyboard input methods (experimental)` | userinterface.keyboard.ibus.enable | **disabled**/enabled |
| User Interface>Input>Keyboard>Input Methods>Methods | `Japanese - Mozc` | userinterface.keyboard.ibus.general.preload-engine-mozc-jp | **disabled**/enabled |

```
- Updated End User License Agreement (EULA) to the February 2025 version.
- Added "No Tofu CJK" fonts supporting e.g. Japanese.
- **Network**
	- Added possibility for assigning an Ethernet device as a slave to a bridge device
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Bridge`  |  `network.interfaces.ethernet.device%.bridge`  |  [] [own]  |    |

```
	  - Currently, only the "own" mode is supported. This creates a bridge with the associated Ethernet device (instance of network.interfaces.ethernet.device%) as its sole slave. Additional slave devices can be added separately.

- **WiFi**

	- Added support for WiFi module of ATrust mt183W.
	- Added newer Realtek WiFi drivers, along with corresponding configuration.
	- Added Realtek WiFi drivers for 8852bu and 8852cu devices.
	- Added new registry keys to configure used driver:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Use 8821cu driver instead of rtw_8821cu for WLAN.`  |  `network.drivers.realtek.use_8821cu`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8812au driver instead of rtw_8812au for WLAN.`  |  `network.drivers.realtek.use_8812au`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8814au driver instead of rtw_8814au for WLAN.`  |  `network.drivers.realtek.use_8814au`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8821au driver instead of rtw_8821au for WLAN.`  |  `network.drivers.realtek.use_8821au`  |  [Auto][Yes][No]  |  *Auto*  |
|  `Use 8821ce driver instead of rtw_8821ce for WLAN.`  |  `network.drivers.realtek.use_8821ce`  |  [Auto][Yes][No]  |  *Auto*  |

```
	- Added registry key for controlling kernel parameters arp_evict_nocarrier and ndisc_evict_nocarrier for WiFi with WPA Supplicant. The default "1" leaves the traditional behaviour unchanged, i.e. the respective tables are evicted particularly during roaming. "0" results in quicker resumption of sending packets after roaming, but it also leads to some packet loss.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `ARP/NDP evict on no-carrier`  |  `network.interfaces.wirelesslan.device0.arp_ndisc_evict_nocarrier`  |  [0][1]  |  *1*  |

```
	- Added registry keys for restricting frequencies used by WPA Supplicant (see the WPA Supplicant documentation regarding the network-specific settings freq_list and scan_freq). In IGEL OS, the settings affect all configured WiFi´s - these may be useful to improve roaming behavior.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `List of frequencies to scan` | `network.interfaces.wirelesslan.device0.scan_freq` | string | empty *Default* |
| `List of allowed frequencies` | `network.interfaces.wirelesslan.device0.freq_list` | string | empty *Default* |

```
	- The default of the following registry keys has been changed from "Default" to "Automatic". It is still the case that "Automatic" means no restriction on the ciphers used and "Default" means CCMP for WPA2 and TKIP for (old industry-standard) WPA. With this change connecting to old access points is more likely to succeed.
	- If the previous "Default" shall be enforced, it must be done in the setup individually for the affected WiFi configurations. This applies not only to newly created configurations but also to those created earlier.
	- The OS12 setup assistant has always explicitly configured "Automatic".
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Data encryption (broadcast/multicast)`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.group_cipher`  |  [Default][TKIP][AES (CCMP)][AES (CCMP) + TKIP][Automatic]  |  *Automatic*  |
|  `Data encryption`  |  `network.interfaces.wirelesslan.device0.alt_ssid%.wpa.pairwise_cipher`  |  [Default][TKIP][AES (CCMP)][AES (CCMP) + TKIP][Automatic]  |  *Automatic*  |

```
- **Audio**

	- Updated audio daemon pipewire to version 1.2.7, wireplumber to version 0.5.7

- **Multimedia**

	- Updated Fluendo multimedia codecs to the following version:
	  - gst-fluendo-aacdec to version 1.0.8
	  - gst-fluendo-h264dec to version 1.0.11
	  - gst-fluendo-hwvadec to version 2.0.6

- **Hardware**

	- Added hardware support for Pepperl+Fuchs BTC24
	- Added hardware support for Pepperl+Fuchs BTC22
	- Added hardware support for the Pepperl & Fuchs dual-mode Bluetooth and WiFi module LM812.
	- Added a new hotkey for Lenovo laptops: Ctrl + Fn + ★ (F12) now launches the default web browser, or, if one is already open, moves the cursor to the address bar for instant URL entry.
	- Added hardware support for Lenovo M70q Gen 6.
	- Added support for new IGEL Business Continuity USB Boot devices - Type A (BC2-LX) and Type C (BC3-LX).
	  - Due to incompatibility a downgrade to IGEL OS base system versions before 12.6.1 PR 1 is not possible.

- **Remote Management**

	- Added support for IGEL Asset Inventory Tracking (AIT). Requires UMS 12.08.100 or later.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Remote Management > Options | `Enable IGEL Asset Inventory Tracking (AIT)` | `system.remotemanager.ait.enable`  | bool | *enabled* (default) / disabled |
| System > Remote Management > Options | `AIT events delay (secs)` | `system.remotemanager.ait.delay` | integer | 6 |

```
	- Added support for backup and restore VM command.
	- Added reporting of host's RAM and CPUs used in a virtual machine which is managed by IMH.
	- Added parameter to configure connection priority of the igelrmserver when connecting to the UMS.
```

|  IGEL Setup  |  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ | ------ |
|  System > Remote Management > Options  |  `Use "igelrmserver" as fallback`  |  `system.remotemanager.igelrmserver.as_fallback`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added option to control whether to wait for (applying) remote settings before starting sessions.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Remote Management > Options | `Delay session start at boot time in order to apply new UMS settings` | `userinterface.sessions.wait-for-ums-config` | bool | enabled / *disabled* (default) |
| System > Remote Management > Options | `Timeout` | `userinterface.sessions.wait-for-ums-config-timeout` | integer | 10 |

```
	- Adjusted display names of officially supported endpoints:
		- DELL WYSE 5070 THIN CLIENT
		- DELL OPTIPLEX 3000 THIN CLIENT
		- ELO I2
		- HP Elite mt645 G7 Mobile Thin Client
		- HP Elite t655 Thin Client
		- HP Elite mt645 G8 Mobile Thin Client
		- HP Pro mt440 G3 Mobile Thin Client
		- HP t640 Thin Client
		- HP t540 Thin Client
		- HP Pro t550 Thin Client
		- HP Elite t755 Thin Client
		- HP Elite t660 Thin Client
		- IGEL H860C
		- IGEL M350C
		- Lenovo ThinkPad L14 Gen4 (AMD)
		- Lenovo ThinkPad L14 Gen4 (Intel)
		- Lenovo ThinkPad L15 Gen4 (AMD)
		- Lenovo ThinkPad L15 Gen4 (Intel)
		- Lenovo ThinkPad L14 Gen3 (Intel)
		- Lenovo ThinkPad L14 Gen3 (AMD)
		- Lenovo K14 Gen1 (Intel)
		- Lenovo K14 Gen1 (AMD)
		- Lenovo ThinkCentre M75q Gen2
		- Lenovo ThinkCentre M70q Gen3
		- Lenovo ThinkEdge SE10
		- Lenovo ThinkCentre Neo50q Gen4
		- Lenovo ThinkStation P3 Tiny
		- Lenovo ThinkPad L13 Gen4 (Intel)
		- Lenovo ThinkPad L13 Gen4 (AMD)
		- Lenovo ThinkPad L13 Gen5 (Intel)
		- Lenovo ThinkPad L14 Gen5 (Intel)
		- Lenovo ThinkPad L14 Gen5 (AMD)
		- Lenovo ThinkPad L16 Gen1 (AMD)
		- Lenovo ThinkPad L16 Gen1 (Intel)
		- Lenovo ThinkCentre M75q Gen5
		- Lenovo ThinkCentre M70q Gen5
		- LG 34CN65x series
		- LG 24CN65x series
		- LG CQ60x series
		- LG 24CQ65x series
		- LG CL600
		- LG 34CN65x series
		- LG 24CR67x series
		- LG 27CQ65x series
		- LG 34CR65x series
		- LG gram 14ZT90R
		- LG gram 15ZT90R
		- LG gram 17ZT90R
		- SINA Workstation S
		- Pepperl+Fuchs BTC22
		- Pepperl+Fuchs BTC24
	- Added the complete data store of the remote management agent to the device logs bundle requested by the UMS.

- **IGEL Desktop**

	- Added a new generic form dialog framework. A detailed documentation (how to use) will be provided via IGEL Knowledge Base.
		 - OpenVPN authentication dialog uses now the newly designed dialog framework.
	- Added new hotkey to enable logoff with a keybinding:
```

|  Parameter  |  Registry   |  Type       |  Value  |
| ------ | ------ | ------ | ------ |
|  `key for hotkey`  |  `sessions.wmcommands16.hotkeymodifier`  |  `range`  |  `Ctrl` (default)  |
|  `enable hotkey`  |  `sessions.wmcommands16.usehotkey`  |  `bool`  |  true/*false* (default)  |
|  `key for hotkey`  |  `sessions.wmcommands16.hotkey`  |  `string`  |  "l" (default)  |

```
- **Licensing**

	- Added support for add-on license "IGEL MANAGED HYPERVISOR"

## Security Fixes

- Fixed some unencrypted legacy parameters which were used as fallback for passwords. The following parameters were removed:
	  - custom_partition.source%.password
	  - network.interfaces.wirelesslan.device0.wpa.passphrase
	  - network.interfaces.wirelesslan.device0.alt_ssid%.wpa.passphrase
- Fixed gtk+3.0 security issue CVE-2024-6655.
- Fixed ffmpeg security issues CVE-2024-7272 and CVE-2024-7055.
- Fixed opensc security issues CVE-2024-8443, CVE-2024-45620, CVE-2024-45619, CVE-2024-45618, CVE-2024-45617, CVE-2024-45616 and CVE-2024-45615.
- Fixed webkit2gtk security issues CVE-2024-54534, CVE-2024-54508, CVE-2024-54505, CVE-2024-54502, CVE-2024-54479, CVE-2024-44309 and CVE-2024-44308.
- Fixed libsoup2.4 security issues CVE-2024-52532, CVE-2024-52531 and CVE-2024-52530.
- Fixed setuptools security issue CVE-2024-6345.
- Fixed avahi security issues CVE-2023-38473, CVE-2023-38472, CVE-2023-38471, CVE-2023-38470 and CVE-2023-38469.
- Fixed glib2.0 security issue CVE-2024-52533.
- Fixed texlive-bin security issue CVE-2024-25262.
- Fixed python3.11 security issues CVE-2024-9287, CVE-2024-7592, CVE-2024-6923, CVE-2024-11168 and CVE-2023-27043.
- Fixed tiff security issues CVE-2024-7006, CVE-2023-52356, CVE-2023-3618, CVE-2023-2908, CVE-2023-26966, CVE-2023-26965 and CVE-2023-25433.
- Fixed dnsmasq security issues CVE-2023-50868, CVE-2023-50387 and CVE-2023-28450.
- Fixed qemu security issue CVE-2024-7409.
- Fixed python-urllib3 security issues CVE-2024-37891, CVE-2023-45803 and CVE-2023-43804.
- Fixed rsync security issues CVE-2024-12747, CVE-2024-12088, CVE-2024-12087, CVE-2024-12086, CVE-2024-12085 and CVE-2024-12084.
- Fixed openjpeg2 security issues CVE-2024-56827, CVE-2024-56826, CVE-2023-39327 and CVE-2021-3575.
- Fixed bind9 security issues CVE-2024-12705 and CVE-2024-11187.
- Fixed pam-pkcs11 security issues CVE-2025-24531 and CVE-2025-24032.
- Fixed libtasn1-6 security issue CVE-2024-12133.
- Fixed gnutls28 security issues CVE-2024-12243 and CVE-2024-12133.
- Fixed openssh security issues CVE-2025-26466 and CVE-2025-26465.
- Fixed openssl security issues CVE-2024-9143 and CVE-2024-13176.
- Fixed xorg-server security issues CVE-2025-26601, CVE-2025-26600, CVE-2025-26599, CVE-2025-26598, CVE-2025-26597, CVE-2025-26596, CVE-2025-26595 and CVE-2025-26594.
- Fixed vim security issues CVE-2024-47814, CVE-2024-43802, CVE-2024-22667, CVE-2023-5344, CVE-2023-4781, CVE-2023-4752, CVE-2023-4738 and CVE-2023-2610.
- Fixed glibc security issue CVE-2025-0395.
- Fixed curl security issues CVE-2025-0167, CVE-2024-9681 and CVE-2024-11053.
- Fixed wget security issue CVE-2024-38428.
- Fixed freetype security issue CVE-2025-27363.
- Fixed webkit2gtk security issues CVE-2024-44308 and CVE-2024-44309
- Fixed webkit2gtk security issues CVE-2025-24162, CVE-2025-24158, CVE-2025-24150, CVE-2025-24143, CVE-2024-54658, CVE-2024-54543, CVE-2024-54534, CVE-2024-54508, CVE-2024-54505, CVE-2024-54502, CVE-2024-54479, CVE-2024-44309, CVE-2024-44308 and CVE-2024-27856.
- Fixed glibc security issue CVE-2025-4802.

- **WiFi**

	- Fixed a critical issue in the regulatory domain configuration, preventing potential privilege escalation and incorrect log entries.

## Resolved Issues

- Fixed: Entering a wrong device encryption password does not lead to an internal error anymore.
- Fixed sporadic file loss or corruption in writable partition /wfs.
- Fixed displaying of custom boot splash on AMD platforms.
- Removed the help menu from Network Tools, as there are no help databases anyway
- Removed broken symlink /var/log/README
- Fixed Safely Remove Hardware tool
- Fixed modification time of files in writable partition /wfs after reboot.
- Fixed issues caused by large applications affecting system stability.
- Fixed an intermittent issue that occasionally disabled remote logging.
- Fixed a race condition in the notification system that caused high CPU usage.
- Fixed errors in failsafe boot.
- Fixed /wfs instabilities:
  - Fixed folder could be incorrectly replaced by a file.
  - Fixed /wfs/rfkill folder was not created properly.
- Fixed tcpdump debug option.
- Adapt logrotate.d to ownership of the files in /var/log/

- **App Management**

	- Fixed app installation with ipkg file on command line were removed after the next UMS connection.
	- Fixed EULA being prompted during multistage updates.

- **Network**

	- Fixed boot failure into desktop when no network connection is established.

- **WiFi**

	- Fixed captive portal pages that required opening a new browser window were not handled correctly.
	- Fixed not possible Wi-Fi connection after entering an incorrect password once.

- **Smartcard**

	- Fixed smartcard resource manager (pcsc-lite) to enable seamless smartcard usage in IGEL AVD, IGEL Remote Desktop, and IGEL Windows 365 sessions.
	- Fixed smartcard resource manager pcsc-lite, ensuring proper smartcard functionality with applications inside AVD, Remote Desktop, and Windows 365 sessions, particularly after reconnection.
	- Added evaluation of environment variable PCSCLITE_STATUS_CHANGE_MAX_TIMEOUT in milliseconds which limits blocking of SCardGetStatusChange in smart card resource manager pcsc-lite. This helps to speed up some particular applications, e.g. Belgian eID Viewer reading cards inside AVD, CPC, RDP and RD Web Access sessions.

- **HID**

	- Fixed sporadic keyboard input problems in local login mask.
	- Fixed usage of base keyboard layouts instead of English for keyboard input methods.
	- Fixed hotkey functionality for switching to next keyboard input method.
	- Fixed keyboard input with Japanese layout.

- **Setup Assistant**

	- Fixed wrongly calculated positioning of UI-elements on high-resolution monitors

- **Audio**

	- Added paramter to ignore any decibel information provided by the ALSA drivers in case the information is incorrect:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Ignore dB`  |  `multimedia.pulseaudio.daemon.ignore-db`  |  bool  |  enabled / *disabled* (default)  |

```
	- Improved default output device selection
	- Fixed showing non-existent internal microphone on Lenovo M75q.
	- Added a new parameter to disable node suspend in pipewire after 5 seconds:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Disable node suspend`  |  `multimedia.pipewire.wireplumber.disable-node-suspend`  |  bool  |  enabled / *disabled* (default)  |

```
	- Fixed problems applying pipewire / pulseaudio changes when admin password is set.
	- Fixed TRRS headset on LG 24CN650

- **Multimedia**

	- Fixed window distortions when playing videos on INTEL Meteor Lake chipsets in Parole Media Player.
	- Fixed memory leak when playing videos.

- **Hardware**

	- Fixed USB on Lenovo v155-15 laptop.
	- Fixed volume slider for:
		  - Poly Savi 8200
		  - Poly Savi 8400
	- The "About" page and the OSC installer show the correct device type and product id for the LG 24CN65x series.
	- The "About" page and the OSC installer show the correct device type and product id for the LG 34CN65x series.
	- Updated fwupd to version 2.0.7-1

- **Remote Management**

	- Fixed file installation - now the files are removed if the post-install action has failed.
	- Fixed retrieving name of the device hardware.
	- Fixed merging of received remote settings - now user related runtime instances of configuration templates are still remaining after merging of remote settings.
	- Fixed enumeration of BT devices which have been paired during the runtime of the IGEL OS.
	- Fixed start delay of the remote management during boot in devices with uninitialized unit id.
	- Fixed ensuring of user permissions for wallpaper files.

- **IGEL Desktop**

	- Fixed login screen and screen lock to show exactly one login mask after connecting additional monitors
	- Fixed visibility of Kerberos login extension input fields.
	- Fixed configuration of custom wallpaper on additional monitors if they must follow configuration for the first monitor.
	- Fixed position of login mask on login screen and screen lock after resume from suspend.
	- Fixed an issue where the taskbar overlapped with parts of the login screen on certain multi-monitor and multi-resolution setups.

- **Licensing**

	- Fixed licensing issue where endpoints appeared unlicensed after suspend.

- **Mobile Broadband**

	- Made disabling of LTE devices more reliable before suspending the system.

## Known Issues

- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.
- When TPM PCR+PIN device encryption is enabled, an additional PIN entry is required the first time a new base system release is booted.

- **App Management**

	- The "Download only" mode after app assignment via UMS, which requires a separate activation step, is not functional in this release. A fix is planned for the next base system (rolling) release.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.
	- Audio devices may not be available in audio tray app. Workaround: Enable Pulseaudio backend by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |

```

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **App Bios Hp**

	- Due to new Secure Boot requirements (kernel lock-down enabled), the HP-BIOS-Tools app currently does not support the following HP Thin Clients:
		- HP t540 Thin Client
		- HP t640 Thin Client
		- HP Pro t550 Thin Client
		- HP Elite t655 Thin Client
		- HP t740 Thin Client
		- HP Elite t755 Thin Client

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- There are some UI elements that are not yet translated in all available user interface languages.
	- In very rare cases, the Start menu or panel may not be visible after boot. A reboot will restore visibility in such cases.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-03-25 - [12.6.1](https://app.igel.com/app/base_system/12.6.1)

```
The new BUILD 12.6.1 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.6.0

## New Features

- Removed Evince PDF / document viewer from IGEL OS base system - which is now available as a standalone app.
- Added UMS as Identity Broker for authentication. AD authentication is redirected via UMS protocol to authenticate users against Active Directory. Requires UMS 12.07.100 or later.
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| Security>Logon>UMS as Identity Broker | `Login with UMS as Identity Broker` | auth.login.igelums | **disabled**/enabled |
| Security>Logon>UMS as Identity Broker | `Skip UMS as Identity Broker login if UMS server is unavailable` | auth.ums.skipifunavailable | **disabled**/enabled |

```
- Added basic support of Japanese keyboard input methods (mozc). Enable using following parameters:
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| User Interface>Input>Keyboard>Input Methods | `Keyboard input methods (experimental)` | userinterface.keyboard.ibus.enable | **disabled**/enabled |
| User Interface>Input>Keyboard>Input Methods>Methods | `Japanese - Mozc` | userinterface.keyboard.ibus.general.preload-engine-mozc-jp | **disabled**/enabled |

```
- Added "No Tofu CJK" fonts supporting e.g. Japanese.

- **Network**

	- Added possibility for assigning an Ethernet device as a slave to a bridge device
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Bridge`  |  `network.interfaces.ethernet.device%.bridge`  |  [] [own]  |    |

```
	  - Currently, only the "own" mode is supported. This creates a bridge with the associated Ethernet device (instance of network.interfaces.ethernet.device%) as its sole slave. Additional slave devices can be added separately.

- **Multimedia**

	- Updated Fluendo multimedia codecs to the following version:
	  - gst-fluendo-aacdec to version 1.0.8
	  - gst-fluendo-h264dec to version 1.0.11
	  - gst-fluendo-hwvadec to version 2.0.6

- **Hardware**

	- Added hardware support for Pepperl+Fuchs BTC24
	- Added hardware support for Pepperl+Fuchs BTC22

- **Remote Management**

	- Added support for IGEL Asset Inventory Tracking (AIT). Requires UMS 12.08.100 or later.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Remote Management > Options | `Enable IGEL Asset Inventory Tracking (AIT)` | `system.remotemanager.ait.enable`  | bool | *enabled* (default) / disabled |
| System > Remote Management > Options | `AIT events delay (secs)` | `system.remotemanager.ait.delay` | integer | 6 |

```
	- Added parameter to configure connection priority of the igelrmserver when connecting to the UMS.
```

|  IGEL Setup  |  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ | ------ |
|  System > Remote Management > Options  |  `Use "igelrmserver" as fallback`  |  `system.remotemanager.igelrmserver.as_fallback`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added option to control whether to wait for (applying) remote settings before starting sessions.
```

| IGEL Setup | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
| System > Remote Management > Options | `Delay session start at boot time in order to apply new UMS settings` | `userinterface.sessions.wait-for-ums-config` | bool | enabled / *disabled* (default) |
| System > Remote Management > Options | `Timeout` | `userinterface.sessions.wait-for-ums-config-timeout` | integer | 10 |

```
	- Adjusted display names of officially supported endpoints:

		- DELL WYSE 5070 THIN CLIENT
		- DELL OPTIPLEX 3000 THIN CLIENT
		- ELO I2
		- HP Elite mt645 G7 Mobile Thin Client
		- HP Elite t655 Thin Client
		- HP Elite mt645 G8 Mobile Thin Client
		- HP Pro mt440 G3 Mobile Thin Client
		- HP t640 Thin Client
		- HP t540 Thin Client
		- HP Pro t550 Thin Client
		- HP Elite t755 Thin Client
		- HP Elite t660 Thin Client
		- IGEL H860C
		- IGEL M350C
		- Lenovo ThinkPad L14 Gen4 (AMD)
		- Lenovo ThinkPad L14 Gen4 (Intel)
		- Lenovo ThinkPad L15 Gen4 (AMD)
		- Lenovo ThinkPad L15 Gen4 (Intel)
		- Lenovo ThinkPad L14 Gen3 (Intel)
		- Lenovo ThinkPad L14 Gen3 (AMD)
		- Lenovo K14 Gen1 (Intel)
		- Lenovo K14 Gen1 (AMD)
		- Lenovo ThinkCentre M75q Gen2
		- Lenovo ThinkCentre M70q Gen3
		- Lenovo ThinkEdge SE10
		- Lenovo ThinkCentre Neo50q Gen4
		- Lenovo ThinkStation P3 Tiny
		- Lenovo ThinkPad L13 Gen4 (Intel)
		- Lenovo ThinkPad L13 Gen4 (AMD)
		- Lenovo ThinkPad L13 Gen5 (Intel)
		- Lenovo ThinkPad L14 Gen5 (Intel)
		- Lenovo ThinkPad L14 Gen5 (AMD)
		- Lenovo ThinkPad L16 Gen1 (AMD)
		- Lenovo ThinkPad L16 Gen1 (Intel)
		- Lenovo ThinkCentre M75q Gen5
		- Lenovo ThinkCentre M70q Gen5
		- LG 34CN65x series
		- LG 24CN65x series
		- LG CQ60x series
		- LG 24CQ65x series
		- LG CL600
		- LG 34CN65x series
		- LG 24CR67x series
		- LG 27CQ65x series
		- LG 34CR65x series
		- LG gram 14ZT90R
		- LG gram 15ZT90R
		- LG gram 17ZT90R
		- SINA Workstation S
		- Pepperl+Fuchs BTC22
		- Pepperl+Fuchs BTC24

- **Licensing**

	- Added support for add-on license "IGEL MANAGED HYPERVISOR"

## Security Fixes

- Set nologin for system users tcpdump and unscd.
- Fixed webkit2gtk security issues CVE-2025-24162, CVE-2025-24158, CVE-2025-24150, CVE-2025-24143, CVE-2024-54658, CVE-2024-54543, CVE-2024-54534, CVE-2024-54508, CVE-2024-54505, CVE-2024-54502, CVE-2024-54479, CVE-2024-44309, CVE-2024-44308 and CVE-2024-27856.
- Fixed pam-pkcs11 security issues CVE-2025-24531 and CVE-2025-24032.
- Fixed libsoup2.4 security issues CVE-2024-52532, CVE-2024-52531 and CVE-2024-52530.
- Fixed bind9 security issues CVE-2024-12705 and CVE-2024-11187.
- Fixed avahi security issues CVE-2023-38473, CVE-2023-38472, CVE-2023-38471, CVE-2023-38470 and CVE-2023-38469.
- Fixed glib2.0 security issue CVE-2024-52533.
- Fixed gnutls28 security issues CVE-2024-12243 and CVE-2024-12133.
- Fixed texlive-bin security issue CVE-2024-25262.
- Fixed openjpeg2 security issues CVE-2024-56827, CVE-2024-56826, CVE-2023-39327 and CVE-2021-3575.
- Fixed python3.11 security issues CVE-2024-9287, CVE-2024-7592, CVE-2024-6923, CVE-2024-11168 and CVE-2023-27043.
- Fixed libtasn1-6 security issue CVE-2024-12133.
- Fixed tiff security issues CVE-2024-7006, CVE-2023-52356, CVE-2023-3618, CVE-2023-2908, CVE-2023-26966, CVE-2023-26965 and CVE-2023-25433.
- Fixed libwebp security issue CVE-2023-4863.
- Fixed dnsmasq security issues CVE-2023-50868, CVE-2023-50387 and CVE-2023-28450.
- Fixed rsync security issues CVE-2024-12747, CVE-2024-12088, CVE-2024-12087, CVE-2024-12086, CVE-2024-12085 and CVE-2024-12084.
- Fixed qemu security issue CVE-2024-7409.
- Fixed python-urllib3 security issues CVE-2024-37891, CVE-2023-45803 and CVE-2023-43804.
- Fixed openssl security issues CVE-2024-9143 and CVE-2024-13176.
- Fixed openssh security issues CVE-2025-26466 and CVE-2025-26465.
- Fixed xorg-server security issues CVE-2025-26601, CVE-2025-26600, CVE-2025-26599, CVE-2025-26598, CVE-2025-26597, CVE-2025-26596, CVE-2025-26595 and CVE-2025-26594.
- Fixed opensc security issues CVE-2024-8443, CVE-2024-45620, CVE-2024-45619, CVE-2024-45618, CVE-2024-45617, CVE-2024-45616 and CVE-2024-45615.

## Resolved Issues

- Fixed some unencrypted legacy parameters which were used as fallback for passwords. The following parameters were removed:

custom_partition.source%.password
network.interfaces.wirelesslan.device0.wpa.passphrase
network.interfaces.wirelesslan.device0.alt_ssid%.wpa.passphrase

- Fixed sporadic file loss or corruption in writable partition /wfs.
- Fixed usage of base keyboard layouts instead of English for keyboard input methods.
- Fixed hotkey functionality for switching to next keyboard input method.
- Fixed Safely Remove Hardware tool
- Fixed modification time of files in writable partition /wfs after reboot.
- Fixed issues caused by large applications affecting system stability.

- **App Management**

	- Fixed app installation with ipkg file on command line were removed after the next UMS connection.

- **Network**

	- Fixed boot failure into desktop when no network connection is established.

- **WiFi**

	- Fixed captive portal pages that required opening a new browser window were not handled correctly.

- **Smartcard**

	- Fixed smartcard resource manager pcsc-lite, ensuring proper smartcard functionality with applications inside AVD, Remote Desktop, and Windows 365 sessions, particularly after reconnection.

- **Setup Assistant**

	- Fixed wrongly calculated positioning of UI-elements on high-resolution monitors

- **Audio**

	- Fixed showing non-existent internal microphone on Lenovo M75q.
	- Added a new parameter to disable node suspend in pipewire after 5 seconds:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Disable node suspend`  |  `multimedia.pipewire.wireplumber.disable-node-suspend`  |  bool  |  enabled / *disabled* (default)  |

```
	- Fixed problems applying pipewire / pulseaudio changes when admin password is set.

- **Multimedia**

	- Fixed window distortions when playing videos on INTEL Meteor Lake chipsets in Parole Media Player.
	- Fixed memory leak when playing videos.

- **Hardware**

	- Fixed USB on Lenovo v155-15 laptop.
	- Fixed volume slider for:
		  - Poly Savi 8200
		  - Poly Savi 8400

- **Remote Management**

	- Fixed file installation - now the files are removed if the post-install action has failed.
	- Fixed retrieving name of the device hardware.

## Known Issues

- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)

- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)
```

----

## 2025-02-11 - [12.6.0](https://app.igel.com/app/base_system/12.6.0)

```
The new BUILD 12.6.0 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.5.2

## New Features

- Added secure mini browser as default handler for URLs without installation of a full browser. This enables Zoom (local app) SSO login.
- Added fwupd in IGEL OS as base for upcoming BIOS-related apps.
- Added custom data partition (e.g. for storing images for screensaver slide show)
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Custom Data Partition Size`  |  `custom_data_partition.size`  |  [(empty)][small][medium][large][(fixed size)]  |  **  |
  
```
	 - Leave empty if this partition is not desired. Apart from small, medium and large an integer may be specified, potentially with K, M or G appended to refer to the respective multiplier. Changes are effective after reboot. The mount point is /custom-data/
- Added option to perform an AD/Kerberos auto logon with predefined credentials.
```

| IGEL Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| `Security / Logon / Active Directory/Kerberos` | `Delay between autologin attempts` | `auth.login.autologin.delay` | `5` |
| `Security / Logon / Active Directory/Kerberos` | `Automatically perform login` | `auth.login.autologin.enable` | **disabled** (default)  / enabled |
| `Security / Logon / Active Directory/Kerberos` | `Username for autologin` | `auth.login.autologin.username` | `` |

```
- Changed update parameter to enhance control over management of assigned apps.. Registry keys were kept to be backward compatible.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Show download progress notification`  |  `update.show_download_progress`  |  bool  |  *true*/false |
|  `Action on app assignment`  |  `update.autoactivate_future_config`  |  range  |  [*Download and activate*][Download][Nothing]  |
|  `Action on app activation`  |  `update.reboot_without_user_interaction`  |  range  |  [*Ask*][Reboot][Nothing]  |

```
- Changed and improved local jobs feature, formerly known as cron job (RTCwake is experimental)
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `If the hw supports it, if this is mark the system will boot up to trigger the action` |  `system.cron.cronjob%.wake_system_on_boot` |  bool  |  *true*/false  |
|  `Job name use for reference` |  `system.cron.cronjob%.name` |  <string>  |  <>  |
|  `Set the user that will run the systemd timer`  |  `system.cron.cronjob%.user` |  range <string>  |  [*root*][user]  |
|  `Set the type of the systemd service that will run the job` |  `system.cron.cronjob%.type` |  range <string>  |  [*custom*][update]  |
|  `Set the command that will be executed at the service timer, if update is defined, the default task of pospone update will be use` |  `system.cron.cronjob%.command` |  string  |  <>  |
|  `Set when the systemd timer needs to be execute in calendar time form. For more information https://manpages.debian.org/buster/systemd/systemd.time.7.en.html` |  `system.cron.cronjob%.calendar_time` |  string  |  <>  |
|  `Set the a random time offset if desire. If not defined it is not use` |  `system.cron.cronjob%.offset` |  string  |  <>  |

```
- Removed VNC Viewer accessory from base system. Tiger VNC Viewer is now offered as an app - as an replacement and to offer a more flexible solution for these session types.
- Updated kernel to version 6.6.60.
- Updated End User License Agreement (EULA) to the February 2025 version.

- **OSC Installer**

	- Changed: Shutdown will be triggered after successful OS installation in unattended mode. Only the PXE installer is still using a reboot action as default.
	- PXE installation is now compatible with Secure Boot.

- **App Management**

	- Changed: Dependency apps are automatically removed if corresponding dependent app(s) are removed.
	- Added support for apps created via IGEL App Creator Portal. These apps are signed by corresponding app signing certificate, issued by IGEL via App Creator Portal. In order to install an app downloaded from IGEL App Creator Portal, the following steps are necessary:
		- Import of received app signing certificate (.crt) as file in UMS using the type "App Signing Certificate"
		- Import app in UMS (as usual)
		- Assigning received certificate and app to the endpoint(s)
	- Added: Possibility to download apps from custom webserver. If any custom webserver is configured, the system will first try to download from the custom webserver. Fallback are the configured app repositories. Requires UMS 12.07.100 or later.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Password for HTTP Auth`  |  `update.external_binary_source%.password`  |  string  |    |
|  `Priority, sources with higher priority will be tried first`  |  `update.external_binary_source%.priority`  |  int  |  100 |
|  `The base URL of the source, apps must be located in a specific subfolder structure`  |  `update.external_binary_source%.url`  |  string  |    |
|  `Root CA certificate to validate the SSL connection`  |  `update.external_binary_source%.certificate`  |  string  |    |
|  `Username for HTTP Auth`  |  `update.external_binary_source%.username`  |  string  |    |

```
- **Network**

	- Added ready-made challenge password retrieval for Microsoft NDES
	  - Set the following to NDES for enabling the feature:
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Password`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.crypt_password`  |     |  string  |  empty *Default*  |
|  `Ready-made Challenge Password Command`  |  `network.scepclient.cert%.use_ready_made_challenge_password_command`  |  [none][NDES]  |  string  |  *none*   |
|  `User name`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.user`  |     |  string  |  empty *Default*  |

```
	  - If the following is not 'none', https will be used. The default "getca" means the CA certificate received in the SCEP GetCA operation. The full path to a different CA certificate may also be specified.
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Debug level`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.debuglevel`  |     |  integer  |  0 *Default*  |
|  `CA certificate`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.cacert`  |   [none (not using https)][from getca operation]   |  string  |   *from getca operation*   |

```
	  - Added configuration for PKCS#7 encryption and signature algorithms (see sscep options -E and -S)
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `PKCS#7 signature algorithm`  |  `network.scepclient.cert%.signalg`  |  [automatic][md5][sha1][sha224][sha256][sha384][sha512]  |  string  |  __ (automatic)  |
|  `PKCS#7 encryption algorithm`  |  `network.scepclient.cert%.encalg`  |  [automatic][des][3des][blowfish][aes128][aes192][aes256]  |  string  |  __ (automatic)  |

```
	  - Content-Type: application/x-pki-message is sent according to RFC 8894 if the following new option is enabled:
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Send Content-Type`  |  `network.scepclient.cert%.sscep.send_content_type`  |     |  bool  |  enabled / _disabled_ (default)  |

```
	  - SCEP: When the CA fingerprint or the CA identifier is changed the client certificate and the client key are not discarded anymore. Just new CA and RA certificates will be downloaded.
	- Added registry key for ignoring hostname received via DHCP
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  Ignore hostname received via DHCP  |  network.dns.hostname_ignore_dhcp  |  bool  |  enabled / _disabled_ (default)  |

```
	- Added MAC address passthrough among Ethernet devices. With the following registry key a LAN device can be specified from which the MAC address shall be adopted. The donor device and any conflicting receiver device will be removed (by unbinding the driver) as long as the receiving device is present.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| `MAC address source` | `network.interfaces.ethernet.device%.mac_source` | [none][LAN][LAN2][LAN3][LAN4] | *none* |

```
	  - Example: If LAN2 and LAN3 are configurations for docking stations that shall adopt the MAC address from LAN, the following two parameters must be set to "LAN":
	    - network.interfaces.ethernet.device1.mac_source
	    - network.interfaces.ethernet.device2.mac_source
	  - Warning: Misconfiguration may result in loss of connectivity

- **WiFi**

	- Added support for WiFi module of ATrust mt183W.

- **Driver**

	- Updated Nvidia driver to version 535 (Debian Bookworm version)

- **Multimedia**

	- Added registry key to switch from fluendo to vaapi gstreamer plugin for h264 hardware acceleration.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch from Fluendo to VAAPI h264 hardware accelerated decoder.`  |  `multimedia.gstreamer.use_vaapi_for_h264`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added VP9 and AV1 video hardware acceleration.
	- Updated Fluendo multimedia codecs to the following version:
	  - gst-fluendo-asfdemux to version 1.0.2
	  - gst-fluendo-h264dec to version 1.0.10
	  - gst-fluendo-hwvadec to version 1.0.10
	  - gst-fluendo-mp3dec to version 1.0.5
	  - gst-fluendo-mpeg4vdec to version 1.0.2
	  - gst-fluendo-wmadec to version 1.0.2
	  - gst-fluendo-wmvdec to version 1.0.2

- **Hardware**

	- Added hardware support for Lenovo ThinkPad L16 Gen1 Intel
	- Added function key support for Lenovo ThinkPad L13 Gen5 Intel, L14 Gen5 AMD/Intel, L16 Gen1 AMD/Intel:
		 - Fn+F1: Loudspeaker Off
		 - Fn+F2: Reduce audio volume
		 - Fn+F3: Increase audio volume
		 - Fn+F4: Mute microphone
		 - Fn+F5: Reduce display brightness
		 - Fn+F6: Increase display brightness
		 - Fn+F7: Display configuration
		 - Fn+F8: Thermal profile mode (L13 Gen5 Intel: Flight mode)
		 - Fn+Ctrl+F9: Screenshot (L13 Gen5 Intel: not mapped to any function)
		 - Fn+Ctrl+F10: Snipping Tool (L13 Gen5 Intel: not mapped to any function)
		 - Fn+Ctrl+F11: Maximise focused window (L13 Gen5 Intel: not mapped to any function)
	- Added hardware support for Lenovo ThinkCentre M75q Gen5.
	- Added hardware support for Lenovo ThinkCentre M70q Gen5.
	- Added configuration-driven hardware detection system.
	- Added hardware support for Lenovo ThinkPad L13 Gen5 Intel
	- Added support for Poly headsets (verified with HP mt645 G8 and t655)
		- Poly Voyager 4320 Microsoft Teams Certified
		- Poly Voyager Focus 2 Microsoft Teams Certified
		- Poly Blackwire 5220 Stereo USB-C Headset
		- Poly Blackwire 3320 Stereo Microsoft Teams Certified
		- Poly Blackwire 3220 Stereo USB-C Headset
		- Poly DA85-M USB to QD Adapter (allows the EP520 (and other Poly quick disconnect headsets) to connect to a USB port on the computer.)
		- Poly EP 520 Bin Headset +QD, incl. Poly DA85-M USB to QD Adapter (allows the EP520 (and other Poly quick disconnect headsets) to connect to a USB port on the computer.)
		- Poly EncorePro 310 Monaural USB-A Headset
		- Poly Savi 8220-M Stereo D2 Headset
		- Poly Savi 8420 Stereo -M D2 Headset
		- Poly Savi 8220 -M D2 USB-A Headset
		- Poly Voyager Free 60+ UC M Carbon Black
	- Note: Call Control via HID buttons is currently not supported.
	- Added hardware support for Lenovo ThinkPad L16 Gen1 AMD.
	- Added hardware support for HP Elite t660 thin client.
	- Replaced the self-developed “Webcam Information” tool with qcam, a standard utility included in most Linux distributions.
	- Updated grub boot code to version 2.12 which fixes a issue with out of memory if using 4K monitor.
	- Changed hardware names of supported LG devices (to only use underscores instead of spaces).

- **Remote Management**

	- Added support for application priorities when performing "Specific device commands" from the WUMS.
	- Added support for Wake on LAN proxy.
	- Added support for UMS files of type 'App Signing Certificate'.
	- Added support for dynamic file types.
	- Added setup parameter to set connection timeout
```

|  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ |
|  `IGEL Remote Management Connect Timeout`        |  `system.remotemanager.connect_timeout`              |  integer                            |  timeout in sec / *45* (default)  |

```
	- Added new fallback strategy for connecting to UMS - now utilizing the list of UMS and ICG server addresses from last successful connection.

- **IGEL Desktop**

	- Added a new generic form dialog framework. A detailed documentation (how to use) will be provided via IGEL Knowledge Base.
		 - OpenVPN authentication dialog uses now the newly designed dialog framework.
	- Added: Prevent user from dimming display brightness completely.
	- Added new parameters to configure which notifications should be shown to the user
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Action for suppressed notifications with user actions`  |  `notification.action_on_suppressed_notifications_with_user_action`  |  range  |  [*default*][cancel]  |
|  `Show notifications greater or equal to a specific severity`  |  `notification.show_notification_severity`  |  range  |  [*all*][info][warning][error][none]  |
|  `Show suppressed notifications in notification panel`  |  `notification.show_suppressed_notifications_in_panel`  |  bool  |  *true*/false |
|  `Suppress notification with user actions`  |  `notification.suppress_notifications_with_user_action`  |  bool  |  *true*/false |

```
	- Changed: Utilizing the newly introduced generic form dialog framework for the user password prompt during session startup.
	- Added new hotkey to enable logoff with a keybinding:
```

|  Parameter  |  Registry   |  Type       |  Value  |
| ------ | ------ | ------ | ------ |
|  `key for hotkey`  |  `sessions.wmcommands16.hotkeymodifier`  |  `range`  |  `Ctrl` (default)  |
|  `enable hotkey`  |  `sessions.wmcommands16.usehotkey`  |  `bool`  |  true/*false* (default)  |
|  `key for hotkey`  |  `sessions.wmcommands16.hotkey`  |  `string`  |  "l" (default)  |

```
- **Licensing**

	- Added catalog entry for add-on license "IGEL Advanced Device Redirection"
	- Added License Enforcement: After a 28-day grace period following the expiration of a subscription license, the apps will become non-functional. Users will receive notifications displaying the remaining days in grace period.

- **Mobile Broadband**

	- Added support for WWAN connection with Quectel EM160R-GL.

- **Virtualization**

	- Added hardware support for SINA workstation.
	- Added clipboard support to allow copy and paste from VMware Hypervisor (vSphere) to IGEL OS 12 guest.

## Security Fixes

- Fixed xorg-server security issue CVE-2024-9632.
- Fixed libheif security issues CVE-2024-41311, CVE-2023-49462 and CVE-2023-29659.
- Fixed python-reportlab security issue CVE-2023-33733.
- Fixed webkit2gtk security issues  CVE-2024-44185, CVE-2024-44244, CVE-2024-44296, CVE-2024-4558, CVE-2024-40794, CVE-2024-40789, CVE-2024-40785, CVE-2024-40782, CVE-2024-40780, CVE-2024-40779 and CVE-2024-40776.
- Fixed nss security issues CVE-2024-6609, CVE-2024-6602 and CVE-2024-0743.
- Fixed libarchive security issue CVE-2024-20696.
- Fixed curl security issue CVE-2024-8096.
- Fixed nghttp2 security issue CVE-2024-28182.
- Fixed ntfs-3g security issue CVE-2023-52890.
- Fixed python3.11 security issue CVE-2024-6232.
- Fixed sqlite3 security issue CVE-2023-7104.
- Fixed openssl security issues CVE-2024-9143 and CVE-2024-5535.
- Fixed python-cryptography security issues CVE-2024-26130 and CVE-2023-49083.
- Fixed ghostscript security issues CVE-2024-46956, CVE-2024-46955, CVE-2024-46953, CVE-2024-46952 and CVE-2024-46951.
- Fixed mpg123 security issue CVE-2024-10573.
- Fixed webkit2gtk security issues CVE-2024-44308 and CVE-2024-44309

## Resolved Issues

- Fixed documentation folder on Lenovo devices preinstalled with IGEL OS.
- Fixed LVFS command line tool fwupdmgr which resulted in the wrong Efi System Partion being selected for BIOS updates.
- Fixed credential passthrough from AD/Kerberos login to applications. In some cases a double login was necessary to perform.
- Fixed keyboard layouts
- Added new parameter to prohibit browsing the whole filesystem in the gtk-filechooser.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Prohibit browsing the whole filesystem`  |  `userinterface.gtk.filechooser.prohibit_filesystem_browsing`  |  bool  |  *enabled* (default) / disabled  |

```
- Fixed instability which occurred if endpoint was not rebooted for > 10 days. Endpoint was not possible to shutdown or reboot, app updates were not performed -  hard reboot was necessary to perform.
- Fixed display of drop down boxes in login screen.
- Fixed: Energy Star logo (shown in the power management options for supported HP devices) is shown after resume from suspend.
- Fixed permission problem with USB storage device removal.
- Fixed sporadic AD passthrough authentication failure, e.g. with RD Web Access login.
- Fixed Grub error message during boot about "/boot/grub/fonts/" not found.
- Fixed displaying of custom boot splash on AMD platforms.
- Removed the help menu from Network Tools, as there are no help databases anyway

- **OSC Installer**

	- Fixed settings injection via IGEL OS Creator.

- **App Management**

	- Fixed credential handling for downloading packages via Distributed App Repository.

- **Network**

	- Fixed iptables usage by adding back symlinks.
	- SCEP: Added a registry key for the case where the SCEP environment does not support certificate renewal in the SCEP sense, i.e. where starting over with the challenge password in the CSR is required.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Renewal method`  |  `network.scepclient.cert%.renewal_method`  |  [Renewal][Start-over][Fallback to start-over]  |  *Renewal*  |

```
	- Fixed issue with e1000e network card not working with powersave settings.
	- Added new registry key to add drivers to blacklist for powersave settings
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `List of drivers seperated by space which have issues with powersave settings.`  |  `system.powersave.powertop_drivers_blacklist`  |  string  |  empty *Default*  |

```
	- Fixed not using 2.5 Gbit/s or 5 Gbit/s network speed although possible.
	- Fixed wrong error messages "Proxy authentication failed." in case proxy does not require authentication.
	- Added parameters to control network proxy error messages. The total amount of messages and the message timeout can be configured:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| `Timeout for proxy error messages` | `network.proxy.settings.sys_proxy_message_timeout` | `10 (default)` |
| `Amount of proxy error messages to show` | `network.proxy.settings.sys_proxy_message_count` | `1 (default)` |

```
	- Fixed automatic network proxy with PAC file: if the PAC script indicates DIRECT for a requested URI, the connection is established directly and not via proxy as before. Furthermore, if no PAC file is specified or can be loaded, all connections are being established directly.
	- Fixed instabilities when using automatic network proxy.
	- Fixed ignoring network proxy URL if no port number is specified.

- **WiFi**

	- Added registry key to allow Network Manager to try a WPA2 configuration when SAE is desired but driver or hardware lack capablities:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `SAE dependent on hardware/driver`  |  `network.interfaces.wirelesslan.device0.wpa.sae_capability_dependent`  |  bool  |  enabled / *disabled* (default)  |

```
		 - This  can be useful in situations where the access point offers WPA3 Personal and WPA2 Personal at the same time.
	- Fixed not possible Wi-Fi connection after entering an incorrect password once.

- **Smartcard**

	- Fixed smartcard resource manager (pcsc-lite) to enable seamless smartcard usage in IGEL AVD, IGEL Remote Desktop, and IGEL Windows 365 sessions.

- **HID**

	- Fixed auto-suspend of USB HID (non us-locale systems)
	- Fixed: The mouse pointer no longer jumps to the center of the primary screen when switching the primary mouse button through the Input Tray app.
	- Fixed hotkey functionality for enabling/disabling the touchpad.

- **Driver**

	- Fixed potential read/write errors for devices utilizing the O2 Micro, Inc. FORESEE E2M2 NVMe SSD bridge. Affected systems include the HP t660 and HP t655.

- **OS Update**

	- Fixed a possible failure while creating of custom CI, logging or debugging partitions.

- **Storage Devices**

	- Fixed start of Disk Utility Accessory after suspend and resume of a device.
	- Fixed external USB drives with partitions using NTFS filesystem (Storage Hotplug).

- **Audio**

	- Added registry keys to prevent automatic switch of bluetooth profile:
		 - For pulseaudio:
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Set pulseaudio auto switching headset to A2DP`  |  `multimedia.pulseaudio.daemon.module-bluetooth-autoswitch-to-a2dp`  |  bool  |  *enabled* (default) / disabled  |

```
- For pipewire:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Autoselection to headset profile`  |  `multimedia.pipewire.wireplumber.autoswitch-to-headset-profile`  |  bool  |  *enabled* (default) / disabled  |

```
	- Fixed internal microphone on Lenovo ThinkPad L14 and L15 Gen4 (AMD).
	- Added registry key to enable / disable analog only profile in pipewire:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable analog only profile`  |  `multimedia.pipewire.wireplumber.enable-analog-only-profile`  |  bool  |  *enabled* (default) / disabled  |
 
```
	- Added registry parameter for switching rear side line-out to a line-in in HP t660 (requires a reboot to become active):
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch back jack to line-in`  |  `system.sound_driver.snd_hda_intel.hp_t660_back_microphone`  |  bool  |  enabled / *disabled* (default)  |


|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Ignore dB`  |  `multimedia.pulseaudio.daemon.ignore-db`  |  bool  |  enabled / *disabled* (default)  |

```
	- Any decibel information given by the ALSA drivers will be ignored (useful if that information is wrong).
	- Fixed internal microphone not working on Lenovo E16 Gen 2 AMD
	- Improved default output device selection

- **Hardware**

	- Fixed Wake on LAN for Dell OptiPlex 3000.
	- Changed network driver on Lenovo Thinkpad L16 AMD Gen1 to r8168 by default.
	- The legacy device IGEL UD7 Model H850C is now shown correctly as "UC1-LX" (not fully supported / unsupported device) instead of "UD7-LX10" in the "About" info page of OS12.
	- Changed network driver on Lenovo ThinkCentre M75q Gen5 to r8168 by default.
	- The "About" page and the OSC installer show the correct device type and product id for the LG 24CN65x series.
	- The "About" page and the OSC installer show the correct device type and product id for the LG 34CN65x series.

- **Remote Management**

	- Fixed installation process of custom CI defined by UMS FWC objects.
	- Fixed rmagent not waiting for correct unit_id
	- Fixed fingerprint check during onboarding if root certificate of a public CA is imported into the UMS.
	- Fixed connecting process on devices having two or more active NICs.
	- Fixed file installation - now it is ensured that all assigned files are installed before applying settings and installing apps. This also fixes the deployment of app signing certificate and app that depends on the certificate at the same time.

- **IGEL Desktop**

	- Fixed application full screen behavior when another monitor is primary than the first.
	- Changed: Login mask for local login is shown on primary screen (instead of the first screen).
	- Fixed: Desktop starts correctly when IGEL disclaimer is configured.
	- Changed timeout for spinning mouse cursor upon wake up from suspend from 60 to 15 seconds.
	- Fixed AD / Kerberos login name handling. By default the name is not expanded with the domain any more (e.g. user -> user@EXAMPLE.COM). To restore the old behavior, set the following parameter:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| `Expand user name` | `auth.login.expand_username` | enabled / **disabled** (default) |

```
	- Fixed additional desktop restart when device encryption with PIN is used.
	- Fixed shadowing dialog disappearing after 2 seconds if language was other than English.
	- Fixed visibility of Kerberos login extension input fields.
	- Fixed issue with screens stays black after hotplug of USB-C dockingstations.

- **Licensing**

	- Fixed issue with license is not detected on some devices.
	- Fixed licensing issue where endpoints appeared unlicensed after suspend.

- **SSO**

	- Fixed Cloud ID Provider login to support more generic OpenID Connect providers, especially Cyberark.

- **Virtualization**

	- Fixed IGEL OS running as a virtual machine on a SINA Workstation S:
		- Added detection method to identify SINA WS host from IGEL OS.
		- Removed the VBoxClient clipboard and drag&drop services.
		- Added VBoxClient vmsvga support.

## Known Issues

- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as Wake on LAN proxy can be shut down by the user or admin
	- If automatic network proxy with PAC file is used, the PAC file will be downloaded multiple times.
	- Proxy passthrough authentication together with AD auto logon does work despite of shown error message during logon.

- **WiFi**

	- WiFi chipset BE200 does not work reliable in WiFi 7 networks.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Multimedia**

	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)
	- Playback of H.264 videos with GPU decoding over a long duration may result in increased memory consumption. As a workaround the gstreamer-vaapi plugin can be enabled with this parameter:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch from Fluendo to VAAPI h264 hardware accelerated decoder.`  |  `multimedia.gstreamer.use_vaapi_for_h264`  |  bool  |  enabled / *disabled* (default)  |

```
- **Hardware**

	- Wake on LAN is not functional on Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	  This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655. Furthermore displays connected to HP G5 Docking Station may not work anymore after system suspend and resume independent from the used hardware.
	- The "Star" special key on recent Lenovo laptop models has not yet been implemented. It's supposed to show the URL bar on a running web browser or launch the default browser if none is running.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)

- **Virtualization**

	- Changing the display configuration (monitor order and layout) should be done from the SINA OS menu bar. Change on IGEL OS results in faulty resolution settings and a mouse offset.
	- After a fresh OSC installation or factory reset, the IGEL "Welcome" screen has a mouse offset when using a dual monitor setup. Workaround: Select any available display configuration from the SINA OS menu bar to trigger an event which sets the correct resolution and therefore solves the issue.
	- If a second display was configured as the primary SINA OS display and is subsequently unplugged, IGEL OS might use the wrong resolution for the primary display. Using the SINA OS key combination Ctrl+Alt+o to show the taskbar is going to trigger a resize event, which automatically sets the correct resolution again. This affects SINA Workstation only.
	- SINA OS supports only 2 displays. If a docking station with 2 external displays is used, make sure to close the Laptop lid prior to starting IGEL OS. Do not open the Laptop lid when 2 external displays are connected.
```

----

## 2024-12-17 - [12.5.2](https://app.igel.com/app/base_system/12.5.2)

```
The new BUILD 12.5.2 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.5.1

## Security Fixes

- Fixed nss security issues CVE-2024-6609, CVE-2024-6602 and CVE-2024-0743.
- Fixed libarchive security issue CVE-2024-20696.
- Fixed ghostscript security issues CVE-2024-46956, CVE-2024-46955, CVE-2024-46953, CVE-2024-46952 and CVE-2024-46951.
- Fixed libheif security issues CVE-2024-41311, CVE-2023-49462 and CVE-2023-29659.
- Fixed python3.11 security issue CVE-2024-6232.
- Fixed python-cryptography security issues CVE-2024-26130 and CVE-2023-49083.
- Fixed python-reportlab security issue CVE-2023-33733.
- Fixed webkit2gtk security issues CVE-2024-4558, CVE-2024-40794, CVE-2024-40789, CVE-2024-40785, CVE-2024-40782, CVE-2024-40780, CVE-2024-40779 and CVE-2024-40776.

## Resolved Issues

- Fixed sporadic AD passthrough authentication failure, e.g. with RD Web Access login.

- **App Management**

	- Fixed credential handling for downloading packages via Distributed App Repository.

- **HID**

	- Fixed auto-suspend of USB HID (non us-locale systems)

## Known Issues

- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as WolProxy can be shut down by the user or admin
	- If automatic network proxy with PAC file is used, the PAC file will be downloaded multiple times.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	 - This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)
	- GRUB version 2.8 in combination with HP Elite t660 (BIOS 0.20) will run into "Out of memory" errors whenever the GRUB boot menu is displayed. This happens:
		- Always in OSC.
		- When entering boot menu by pressing Escape during regular IGEL OS startup.
		- A workaround is to [temporarily] boot OSC in verbose mode or connect an HD display when requiring access to the IGEL OS boot menu. This will be fixed in IGEL OS 12.6 by switching to GRUB 2.12.
	- The "Star" special key on recent Lenovo laptop models has not yet been implemented. It's supposed to show the URL bar on a running web browser or launch the default browser if none is running.
	- HP Elite t660 units may run into SquashFS errors during startup. This happens primarily during stress tests. As a workaround, please restart the unit.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)

- **Virtualization**

	- Changing the display configuration (monitor order and layout) should be done from the SINA OS menu bar. Change on IGEL OS results in faulty resolution settings and a mouse offset.
	- After a fresh OSC installation or factory reset, the IGEL "Welcome" screen has a mouse offset when using a dual monitor setup. Workaround: Select any available display configuration from the SINA OS menu bar to trigger an event which sets the correct resolution and therefore solves the issue.
	- If a second display was configured as the primary SINA OS display and is subsequently unplugged, IGEL OS might use the wrong resolution for the primary display. Using the SINA OS key combination Ctrl+Alt+o to show the taskbar is going to trigger a resize event, which automatically sets the correct resolution again. This affects SINA Workstation only.
	- SINA OS supports only 2 displays. If a docking station with 2 external displays is used, make sure to close the Laptop lid prior to starting IGEL OS. Do not open the Laptop lid when 2 external displays are connected.
```

----

## 2024-11-14 - [12.5.1](https://app.igel.com/app/base_system/12.5.1)

```
The new BUILD 12.5.1 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.5.0

## New Features

- Added a new generic form dialog framework. A detailed documentation (how to use) will be provided via IGEL Knowledge Base.
	 - OpenVPN authentication dialog uses now the newly designed dialog framework.
- Added secure mini browser as default handler for URLs without installation of a full browser. This enables Zoom (local app) SSO login.
- Added fwupd in IGEL OS as base for upcoming BIOS-related apps.
- Added custom data partition (e.g. for storing images for screensaver slide show)
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Custom Data Partition Size`  |  `custom_data_partition.size`  |  [(empty)][small][medium][large][(fixed size)]  |  **  |
	 
```
	 - Leave empty if this partition is not desired. Apart from small, medium and large an integer may be specified, potentially with K, M or G appended to refer to the respective multiplier. Changes are effective after reboot. The mount point is /custom-data/
- **OSC Installer**
	- Changed: Shutdown will be triggered after successful OS installation in unattended mode. Only the PXE installer is still using a reboot action as default.
- **App Management**
	- Changed: Dependency apps are automatically removed if corresponding dependent app(s) are removed.
	- Added: Possibility to download apps from custom webserver. If any custom webserver is configured, the system will first try to download from the custom webserver. Fallback are the configured app repositories. Requires UMS 12.07.100 or later.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Password for HTTP Auth`  |  `update.external_binary_source%.password`  |  string  |    |
|  `Priority, sources with higher priority will be tried first`  |  `update.external_binary_source%.priority`  |  int  |  100 |
|  `The base URL of the source, apps must be located in a specific subfolder structure`  |  `update.external_binary_source%.url`  |  string  |    |
|  `Root CA certificate to validate the SSL connection`  |  `update.external_binary_source%.certificate`  |  string  |    |
|  `Username for HTTP Auth`  |  `update.external_binary_source%.username`  |  string  |    |

```

- **Network**

	- Added ready-made challenge password retrieval for Microsoft NDES
	  - Set the following to NDES for enabling the feature:
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Password`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.crypt_password`  |     |  string  |  empty *Default*  |
|  `Ready-made Challenge Password Command`  |  `network.scepclient.cert%.use_ready_made_challenge_password_command`  |  [none][NDES]  |  string  |  *none*   |
|  `User name`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.user`  |     |  string  |  empty *Default*  |

```
	  - If the following is not 'none', https will be used. The default "getca" means the CA certificate received in the SCEP GetCA operation. The full path to a different CA certificate may also be specified.
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Debug level`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.debuglevel`  |     |  integer  |  0 *Default*  |
|  `CA certificate`  |  `network.scepclient.cert%.ndes.challenge_password_retrieval.cacert`  |   [none (not using https)][from getca operation]   |  string  |   *from getca operation*   |

```
	  - Added configuration for PKCS#7 encryption and signature algorithms (see sscep options -E and -S)
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `PKCS#7 signature algorithm`  |  `network.scepclient.cert%.signalg`  |  [automatic][md5][sha1][sha224][sha256][sha384][sha512]  |  string  |  __ (automatic)  |
|  `PKCS#7 encryption algorithm`  |  `network.scepclient.cert%.encalg`  |  [automatic][des][3des][blowfish][aes128][aes192][aes256]  |  string  |  __ (automatic)  |

```
	  - Content-Type: application/x-pki-message is sent according to RFC 8894 if the following new option is enabled:
```

|  Parameter  |  Registry   |  Range      |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Send Content-Type`  |  `network.scepclient.cert%.sscep.send_content_type`  |     |  bool  |  enabled / _disabled_ (default)  |

```
	  - SCEP: When the CA fingerprint or the CA identifier is changed the client certificate and the client key are not discarded anymore. Just new CA and RA certificates will be downloaded.
	- Added registry key for ignoring hostname received via DHCP
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Ignore hostname received via DHCP`  |  network.dns.hostname_ignore_dhcp  |  bool  |  enabled / _disabled_ (default)  |

```

- **Hardware**

	- Added hardware support for Lenovo ThinkPad L16 Gen1 Intel
	- Added hardware support for Lenovo ThinkPad L16 Gen1 AMD
	- Added function key support for Lenovo ThinkPad L13 Gen5 Intel, L14 Gen5 AMD/Intel, L16 Gen1 AMD/Intel:
		 - Fn+F1: Loudspeaker Off
		 - Fn+F2: Reduce audio volume
		 - Fn+F3: Increase audio volume
		 - Fn+F4: Mute microphone
		 - Fn+F5: Reduce display brightness
		 - Fn+F6: Increase display brightness
		 - Fn+F7: Display configuration
		 - Fn+F8: Thermal profile mode (L13 Gen5 Intel: Flight mode)
		 - Fn+Ctrl+F9: Screenshot (L13 Gen5 Intel: not mapped to any function)
		 - Fn+Ctrl+F10: Snipping Tool (L13 Gen5 Intel: not mapped to any function)
		 - Fn+Ctrl+F11: Maximize focused window (L13 Gen5 Intel: not mapped to any function)
	- Added hardware support for Lenovo ThinkPad L13 Gen5 Intel
	- Added hardware support for HP Elite t660 thin client.
	- Validated support for Intel i226, 2.5Gbps ethernet card (copper and fiber) for HP t755 devices.
	- Validated support for Allied Telesis 2914SP Gbps PCIe network adapter with SFP Port for HP t755 devices.
	- Changed hardware names of supported LG devices (to only use underscores instead of spaces).

- **Remote Management**

	- Added setup parameter to set connection timeout
```

|  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ |
|  `IGEL Remote Management Connect Timeout`        |  `system.remotemanager.connect_timeout`              |  integer                            |  timeout in sec / *45* (default)  |

```

- **Mobile Broadband**

	- Added support for WWAN connection with Quectel EM160R-GL.

## Security Fixes

- Fixed bubblewrap security issue CVE-2024-42472.
- Fixed webkit2gtk security issues CVE-2024-4558, CVE-2024-40794, CVE-2024-40789, CVE-2024-40785, CVE-2024-40782, CVE-2024-40780, CVE-2024-40779 and CVE-2024-40776.
- Fixed openvpn security issue CVE-2024-5594.
- Fixed wpa security issue CVE-2024-5290.
- Fixed tigervnc security issue CVE-2014-8240.
- Fixed bind9 security issues CVE-2024-4076, CVE-2024-1975, CVE-2024-1737 and CVE-2024-0760.
- Fixed aom security issue CVE-2024-5171.
- Fixed curl security issue CVE-2024-7264.
- Fixed expat security issues CVE-2024-45492, CVE-2024-45491 and CVE-2024-45490.
- Fixed ghostscript security issues CVE-2024-29509, CVE-2024-29508, CVE-2024-29507 and CVE-2024-29506.
- Fixed python3.11 security issues CVE-2024-8088, CVE-2024-4032 and CVE-2024-0397.
- Fixed openssl security issues CVE-2024-6119, CVE-2024-4741, CVE-2024-4603 and CVE-2024-2511.
- Fixed qemu security issue CVE-2024-4467.
- Fixed openssl1.1 security issues CVE-2024-5535, CVE-2024-4741 and CVE-2024-2511.
- Fixed openssh security issue CVE-2024-39894.
- Fixed cups security issues CVE-2024-47175 and CVE-2024-35235.
- Fixed cups-filters security issues CVE-2024-47176 and CVE-2024-47076.

## Resolved Issues

- Fixed documentation folder on Lenovo devices preinstalled with IGEL OS.
- Fixed: Removed command which damaged the bootreg. Not possible to confirm the final root cause yet.
- Fixed LVFS command line tool fwupdmgr which resulted in the wrong Efi System Partion being selected for BIOS updates.
- Fixed credential passthrough from AD/Kerberos login to applications. In some cases a double login was necessary to perform.
- Fixed keyboard layouts
- Fixed instability which occurred if endpoint was not rebooted for > 10 days. Endpoint was not possible to shutdown or reboot, app updates were not performed -  hard reboot was necessary to perform.
- Fixed: Energy Star logo (shown in the power management options for supported HP devices) is shown after resume from suspend.

- **OSC Installer**

	- Fixed settings injection via OSCreator.

- **Network**

	- Added back symlinks for iptables
	- Fixed not using 2.5 Gbit/s or 5 Gbit/s network speed although possible.
	- Fixed wrong error messages "Proxy authentication failed." in case proxy does not require authentication.
	- Added parameters to control network proxy error messages. The total amount of messages and the message timeout can be configured:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| `Timeout for proxy error messages` | `network.proxy.settings.sys_proxy_message_timeout` | `10 (default)` |
| `Amount of proxy error messages to show` | `network.proxy.settings.sys_proxy_message_count` | `1 (default)` |

```
	- Fixed automatic network proxy with PAC file: if the PAC script indicates DIRECT for a requested URI, the connection is established directly and not via proxy as before. Furthermore, if no PAC file is specified or can be loaded, all connections are being established directly.
	- Fixed instabilities when using automatic network proxy.

- **WiFi**

	- Added registry key to allow Network Manager to try a WPA2 configuration when SAE is desired but driver or hardware lack capabilities:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `SAE dependent on hardware/driver`  |  `network.interfaces.wirelesslan.device0.wpa.sae_capability_dependent`  |  bool  |  enabled / *disabled* (default)  |

```
		 - This  can be useful in situations where the access point offers WPA3 Personal and WPA2 Personal at the same time.

- **OS Update**

	- Fixed a possible failure while creating of custom CI, logging or debugging partitions.

- **Storage Devices**

	- Fixed start of Disk Utility Accessory after suspend and resume of a device.
	- Fixed external USB drives with partitions using NTFS filesystem (Storage Hotplug).

- **VirtualBox**

	- Fixed IGEL OS running as a virtual machine on a SINA Workstation S:
		- Added detection method to identify SINA WS host from IGEL OS.
		- Removed the VBoxClient clipboard and drag&drop services.
		- Added VBoxClient vmsvga support.

- **Audio**

	- Added registry parameter for switching rear side line-out to a line-in in HP t660 (requires a reboot to become active):
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch back jack to line-in`  |  `system.sound_driver.snd_hda_intel.hp_t660_back_microphone`  |  bool  |  enabled / *disabled* (default)  |

```

- **Hardware**

	- Changed network driver on Lenovo Thinkpad L16 AMD Gen1 to r8168 by default.
	- The legacy device IGEL UD7 Model H850C is now shown correctly as "UC1-LX" (not fully supported / unsupported device) instead of "UD7-LX10" in the "About" info page of OS12.
	- Changed network driver on Lenovo ThinkCentre M75q Gen5 to r8168 by default.

- **Remote Management**

	- Fixed connecting process on devices having two or more active NICs.
	- Fixed file installation - now it is ensured that all assigned files are installed before applying settings and installing apps. This also fixes the deployment of app signing certificate and app that depends on the certificate at the same time.

- **IGEL Desktop**

	- Fixed: Desktop starts correctly when IGEL disclaimer is configured.
	- Changed timeout for spinning mouse cursor upon wake up from suspend from 60 to 15 seconds.
	- Fixed additional desktop restart when device encryption with PIN is used.

- **SSO**

	- Fixed Cloud ID Provider login to support more generic OpenID Connect providers, especially Cyberark.

## Known Issues

- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- Automatic proxy configuration: PAC file URL does not support https scheme.

- **OSC Installer**

	- Deployment via PXE is not supported with 12.5.1 base system.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.
	- Device configured as WolProxy can be shut down by the user or admin
	- If automatic network proxy with PAC file is used, the PAC file will be downloaded multiple times.

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	 - This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Lenovo L13 Gen5 and L14 Gen5  Intel video codec errors (graphic glitches during accelerated video playback)
	- GRUB version 2.8 in combination with HP Elite t660 (BIOS 0.20) will run into "Out of memory" errors whenever the GRUB boot menu is displayed. This happens:
		- Always in OSC.
		- When entering boot menu by pressing Escape during regular IGEL OS startup.
		- A workaround is to [temporarily] boot OSC in verbose mode or connect an HD display when requiring access to the IGEL OS boot menu. This will be fixed in IGEL OS 12.6 by switching to GRUB 2.12.
	- The "Star" special key on recent Lenovo laptop models has not yet been implemented. It's supposed to show the URL bar on a running web browser or launch the default browser if none is running.
	- HP Elite t660 units may run into SquashFS errors during startup. This happens primarily during stress tests. As a workaround, please restart the unit.
	- On Lenovo ThinkPad L13 Intel Gen5, the functions keys Ctrl+Fn+F9, Ctrl+Fn+F10 and Ctrl+Fn+F11 are not mapped.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **Mobile Broadband**

	- F11 flight mode function key does not switch off mobile broadband on HP Elite mt645 G7. (Deactivate mobile broadband in Network / Mobile Broadband settings)

- **Virtualization**

	- Changing the display configuration (monitor order and layout) should be done from the SINA OS menu bar. Change on IGEL OS results in faulty resolution settings and a mouse offset.
	- After a fresh OSC installation or factory reset, the IGEL "Welcome" screen has a mouse offset when using a dual monitor setup. Workaround: Select any available display configuration from the SINA OS menu bar to trigger an event which sets the correct resolution and therefore solves the issue.
	- If a second display was configured as the primary SINA OS display and is subsequently unplugged, IGEL OS might use the wrong resolution for the primary display. Using the SINA OS key combination Ctrl+Alt+o to show the taskbar is going to trigger a resize event, which automatically sets the correct resolution again. This affects SINA Workstation only.
	- SINA OS supports only 2 displays. If a docking station with 2 external displays is used, make sure to close the Laptop lid prior to starting IGEL OS. Do not open the Laptop lid when 2 external displays are connected.
```

----

## 2024-09-24 - [12.5.0](https://app.igel.com/app/base_system/12.5.0)

```
The new BUILD 12.5.0 for IGEL Workspace is ready.

These are the release notes published with that release:

Changelog for IGEL OS Base System @ 12.5.0

# Changes since: 12.4.0

## New Features

- Updated base system to Debian 12 (bookworm) base.
- Added: Strace and tcpdump debug tools are part of IGEL OS base system. tcpdump is configurable in registry with instances of debug.tcpdump%.
- Fixed fail safe boot functionality.
- Changed default of power saving settings for screen getting dimmed to 20% after 120 seconds inactivity.
```

|  Setup  |  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ | ------ |
|  `System > Power Options > Display > Brightness Reduction`  |  `On inactivity reduce to`  |  `x.xserver%.brightness_level_ac`  |  integer  |  20 *Default*  |
|  `System > Power Options > Display > Brightness Reduction`  |  `Reduce after`  |  `x.xserver%.brightness_on_ac`  |  integer  |  120 *Default*  |
|  `System > Power Options > Display > Brightness Reduction`  |  `Reduce after`  |  `x.xserver%.brightness_on_battery`  |  integer  |  120 *Default*  |

```
- Added further registry keys for influencing power consumption (Auto means active on all Lenovo devices with battery):
```

|  Parameter  |  Registry   |  Range      |  Value      |  Type       |
| ------ | ------ | ------ | ------ | ------ |
|  `Call idle actions on battery after this time of inactivity (greater 10 seconds, value 9 or lower is never)`  |  `system.powersave.idle_action_on_battery`  |  |  50 *Default*  |  integer  |
|  `Use powertop auto tune to reduce power usage`  |  `system.powersave.powertop_auto_tune`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Use laptop mode to reduce power usage`  |  `system.powersave.laptop_mode`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Clock down AMDGPU if system is idle (idle action time reached).`  |  `system.powersave.clock_down_amdgpu_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Clock down Intel GPU if system is idle (idle action time reached).`  |  `system.powersave.clock_down_i915_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Set Ryzen CPU to power save mode if system is idle (idle action time reached).`  |  `system.powersave.use_ryzenadj_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Set Intel CPU to power save mode if system is idle (idle action time reached).`  |  `system.powersave.use_energy_policy_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Call idle actions on AC after this time of inactivity (greater 10 seconds, value 9 or lower is never)`  |  `system.powersave.idle_action_on_ac`  |  |  50 *Default*  |  integer  |

```
- Added system wide proxy support with manual and automatic proxy configuration (PAC and WPAD). Proxy configuration is available at IGEL Setup > Network > Proxy.
- Changed IGEL logo placement on default wallpaper.
- Added possiblibility to define post-session commands for generic processes in base_system.
```

|  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ |
|  `Ignore command lines`  |  `userinterface.postsession.process%.ignoredargs`  |  string  |  empty *Default*  |  |
|  `Activate generic base_system post-session command`  |  `userinterface.postsession.enabled`  |  bool  |  enabled / *disabled* (default)  |  |
|  `The post-session command to be executed`  |  `userinterface.postsession.command`  |  |  **  |  [Logoff][Shutdown][Enter custom command here]  |
|  `This session will have priority in executing the post-session command`  |  `userinterface.postsession.force`  |  bool  |  enabled / *disabled* (default)  |  |
|  `Process name`  |  `userinterface.postsession.process%.name`  |  string  |  empty *Default*  |  |
|  `Valid return codes`  |  `userinterface.postsession.process%.validrcs`  |  string  |  empty *Default*  |  |

```
- Improved multisession support for post-session commands: In case multiple sessions run in parallel with a set post-session command, command is only triggered when all sessions are finished successfully.
  If session has the 'force' post-session command parameter set, the command is triggered immediately once the session is finished.
- Updated kernel to 6.6.38 version.
- Added support for USB serial adapters in verbose boot mode (Linux kernel console) for debugging purposes. This is controlled by registry parameter `system.kernel.bootparams.serial_console_debug`
- Added option to set hardware clock. The default, Auto, will look for Windows partitions and, if present, assume that Windows is installed and the real time clock is set to local time.
```

|  Setup  |  Parameter   |  Registry    |  Range  |
| ------ | ------ | ------ | ------ |
|  System > Time and Date  |  `HW clock timezone`   |  `system.time.hwclock_timezon`  |  [Auto (default)] [UTC] [localtime]  |

```
- Added Chinese input support with Intelligent Pinyin method (experimental).
  - Enable Input Methods with parameter
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Keyboard Input Methods (experimental) | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.enable | false(default) / true |

```
  - Enable Pinyin method:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Chinese Intelligent Pinyin | User Interface>Input>Keyboard>Input Methods>Methods | userinterface.keyboard.ibus.general.preload-engine-libpinyin | false(default) / true |

```
  - Enable Bopomofo method:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Chinese Bopomofo | User Interface>Input>Keyboard>Input Methods>Methods | userinterface.keyboard.ibus.general.preload-engine-libbopomofo | false(default) / true |

```
  - Further properties:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Auto hide timeout | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.panel.auto-hide-timeout | 10000 (default) |
| Next Input method | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.general.hotkeys.triggers | <Super>space (default) |
| Candidates orientation | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.panel.lookup-table-orientation | vertical (default) / horizontal |
| Show property panel | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.panel.show | do not show (default) / hide automatically / always |

```
  - Intelligent Pinyin properties:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Initial state Simplified Chinese | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-simplified-chinese | false / true(default) |
| Initial state Chinese | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-chinese | false / true(default) |
| Initial state full width | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-full | false(default) / true |
| Initial state full punctuations | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-full-punct | false / true(default) |

```
- **OSC Installer**

	- Changed the size of the dummy partition from 1GB to 100MB or 10MB, depending on the storage capacity.
	- Changed: Reduced size of 1st partition on UD Pocket - effective with new installations (via OSC) or factory deployment of 12.4.1 or later.
	- Added new options for factory image creation:
	  - With the "Reset after first boot" option a deployed image can be tested and any change is resetted after boot.
	  -  With the "Automatically shutdown at first boot" option a deployed image does a self-check and automatically shuts down afterwards. A log file of this deployment self-check is written to the 1st partition.

- **App Management**

	- Added support for apps created via IGEL App Creator Portal. These apps are signed by corresponding app signing certificate, issued by IGEL via App Creator Portal. In order to install an app downloaded from IGEL App Creator Portal, the following steps are necessary:
		- Import of received app signing certificate (.crt) as file in UMS using the type "App Signing Certificate"
		- Import app in UMS (as usual)
		- Assigning received certificate and app to the endpoint(s)
	- Added: With the upcoming switch to bookworm as base for IGEL OS 12, a compatibility app was introduced for offering compatibility with all current released apps. If required, this app will automatically installed after the update to 12.5. A second reboot is needed after the update.
		 - With Base Sytem >= 12.4.2 the additional reboot is not needed as the compatibility app is directly installed with the Base System update.

- **Network**

	- Added Wake on LAN support via USB-C-to-LAN adapters
		- Activated by enabling any of the Wake on LAN settings of LAN Interfaces
		- Only Wake on LAN from Suspend is supported

- **WiFi**

	- Added option for DHCP refresh after roaming (within the same network).
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Refresh DHCP after roaming`  |  `network.interfaces.wirelesslan.device0.roam_refresh_dhcp`  |  bool  |  enabled / *disabled* (default)  |

```
- **HID**

	- Added: In case no other input devices (keyboard or mouse) are detected on the device and there are bluetooth input devices available to pair, they will be automatically paired after booting as long as the parameter devices.bluetooth.auto_pair_if_no_input is set to true (which is the default)

- **Setup Assistant**

	- Changed label of WiFi configuration dialog in Setup Assistant (Country or Region).

- **Driver**

	- Updated libccid to version 1.5.5 to support rf IDEAS USB reader.

- **Print-Center**

	- Added information about print-jobs to the print-center tray app to inform about queued or running jobs. Completed or canceled jobs are not shown in tray app.
	- Added option to cancel a print job
	- Added system notification in case of failed print jobs.
	- Added option to print test page on connected printer.
	- Added print-center tray app to search and connect local or network printers. The tray app requires the CUPS printing app and uses Avahi to discover available network printers. For best results use CUPS printing app >= 1.2.0 older versions do not support auto discovery.
		 - New parameter were added to enable/disable the tray app and to enable/disable Avahi for auto discovery
```

|  Setup  |  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ | ------ |
|  `Apps > Avahi Daemon`  |  `Enable the Avahi daemon`  |  `app.avahi_daemon.enable`  |  boolean  |  true *default* / false  |
|  `User Interface > Desktop > Taskbar Items`  |  `Show print-center tray icon on desktop`  |  `userinterface.system_tray.printer.desktop`  |  boolean  |  true *default* / false  |
|  `User Interface  > Screenlock / Screensaver > Taskbar`  |  `Show print-center tray icon on screenlock`  |  `userinterface.system_tray.printer.lockscreen`  |  boolean  |  true / false *default*  |

```
- **Audio**

	- Changed: On first boot (after installation) all devices are set to 50% volume.
	- Changed default audio backend to pipewire. Pulseaudio backend is still available and can be activated by registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Audiobackend`  |  `multimedia.audiobackend`  |  [pipewire][pulseaudio]  |  *pipewire*  |
```
	- Removed parameter as no longer required / feature is offered via tray app now.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Volume Control per Application`  |  `userinterface.sound.app_volume_ctrl`  |  bool  |  *enabled* (default) / disabled  |

```
- **Multimedia**

	- Updated Fluendo multimedia codecs to the following version:
	- gst-fluendo-asfdemux to version 1.0.2
	- gst-fluendo-h264dec to version 1.0.10
	- gst-fluendo-hwvadec to version 1.0.10
	- gst-fluendo-mp3dec to version 1.0.5
	- gst-fluendo-mpeg4vdec to version 1.0.2
	- gst-fluendo-wmadec to version 1.0.2
	- gst-fluendo-wmvdec to version 1.0.2
	- Added VP9 and AV1 video hardware acceleration.
	- Added registry key to switch from fluendo to vaapi gstreamer plugin for h264 hardware acceleration.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Switch from Fluendo to VAAPI h264 hardware accelerated decoder.`  |  `multimedia.gstreamer.use_vaapi_for_h264`  |  bool  |  enabled / *disabled* (default)  |

```
- **Hardware**

	- Improved power consumption on Lenovo ThinkPad L14 Intel Gen5.
	- Added hardware support for Lenovo ThinkPad L14 AMD Gen5.
	- Changed energy savings settings for HP Elite mt645 G8.
	- Added hardware support for Lenovo ThinkCentre M75q Gen5.
	- Added hardware support for Lenovo ThinkCentre M70q Gen5.
	- Added hardware support for Lenovo ThinkPad L14 Intel Gen5.
	- Added hardware support for LG gram 14ZT90R, 15ZT90R and 17ZT90R.

- **Remote Management**

	- Added option to set rank of UMS connectors. UMS version 12.04.120 or later is required.
```

|  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ |
|  `Ranking of connectors`   |  `system.remotemanager.connectorranking`           |  string                                |  *no preference*(default) / prefer UMS /   prefer ICG  |
|  `connector type`   |  `system.remotemanager.connector%.type`           |  string                                |  ums/icg/*undefined*(default)      |

```
		 - The `connector type` parameter is set automatically by UMS.
		 - If `Ranking of connectors` is set to "prefer ICG", the rmagent tries to connect to an ICG and only connects to an UMS server, if no ICG is reachable or configured.
		 -  If `Ranking of connectors` is set to "prefer UMS", the rmagent tries to connect to an UMS and only connects to an ICG, if no UMS is reachable or configured.
		 -  If `Ranking of connectors` is set to "no preference", the rmagent connects randomly to any configured device-connector.
	- Added support for UMS files of type 'App Signing Certificate'.
	- Added support for application priorities when performing "Specific device commands" from the WUMS.
	- Improved merging of received settings - merging process ignores parameters which are no longer existent in system.
	- Added support for dynamic file types.
	- Added setup parameter for setting of the UMS structure tag. The UMS structure tag can now additionally be set by value of this parameter. For setting or getting of the currently used UMS structure tag the commands /sbin/rmagent-set-structure-tag -t <TAG> and /sbin/rmagent-get-structure-tag can be used.
```

|  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ |
|  `Structure tag`  |  `system.remotemanager.ums_structure_tag`  |  string  |    |

```
- **IGEL Desktop**

	- Added: Prevent user from dimming display brightness completely.
	- Added display of device type icons for discovered and paired bluetooth devices in bluetooth tray app.
	- Added: Bluetooth tray app supports input of a custom pairing pin code for older devices - if the pairing process does not work with default pin code.
	- Added Bluetooth tray app to system tray
	- Added: Secure pairing with passkey or pincode in Bluetooth tray app.
	- Added shutdown lid action for battery-powered and wired operation.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Lid close action while not plugged in`  |  `system.actions.lid.battery`  |  [Turn off display][Suspend][Shutdown]  |  *Suspend*  |
|  `Lid close action while plugged in`  |  `system.actions.lid.ac`  |  [Turn off display][Suspend][Shutdown]  |  *Suspend*  |

```
- **Licensing**

	- Added catalog entry for add-on license "IGEL Advanced Device Redirection"

- **Mobile Broadband**

	- Added support for Quectel CAT 61K-GL WW SKU - EM061K-GL on Lenovo ThinkPads L14 Intel/AMD Gen5 and L16 Intel/AMD Gen1
	- Updated Lenovo FCC Unlock Tool to version 2.3

- **SSO**

	- Changed / renamed Azure AD IDP to Microsoft Entra ID.
	- Added configuration of OpenID Connect scope value for authentication request:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `OpenID Connect scope`  |  `auth.cloudidp.scope`  |  string  |  openid profile email *Default*  |

```
	- Added a parameter to Entra ID SSO which allows to add additional scopes.
	- Changed / improved error messages for SSO login.
	- Added: Configurable list of allowed hosts for redirection:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `List of allowed hosts for redirection`  |  `auth.cloudidp.host_allowlist`  |  string  |  empty *Default*  |

```
- **Virtualization**

	- Added services related to VirtualBox Guest Additions.
	- Added support for virtualization environments:
		 - Oracle VM VirtualBox / VirtIO (kernel layer)
		 - VMware Workstation
		 - QEMU (limited support only)
		 - SPICE (virt-viewer) (limited support only)

## Security Fixes

- Fixed a privilege escalation issue in the starter license. Acknowledgements to Zack Didcott for responsible disclosure.
- Fixed libxml2 security issue CVE-2024-25062.
- Fixed python-cryptography security issue CVE-2023-50782.
- Fixed dnsmasq security issues CVE-2023-50868 and CVE-2023-50387.
- Fixed vim security issue CVE-2024-22667.
- Fixed nss security issues CVE-2023-6135, CVE-2023-5388 and CVE-2023-4421.
- Fixed shadow security issue CVE-2023-4641.
- Fixed nghttp2 security issue CVE-2024-28182.
- Fixed less security issue CVE-2024-32487.
- Fixed xorg-server security issues CVE-2024-31080, CVE-2024-31081 and CVE-2024-31083.
- Added registry key to enable support for byteswapped clients, disabled by default for security reasons:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable support for byteswapped X clients.`  |  `x.xserver%.allowbyteswappedclients`  |  bool  |  enabled / *disabled* (default)  |

```
- Fixed wpa security issue CVE-2023-52160.
- Fixed gdk-pixbuf security issue CVE-2022-48622.
- Fixed python3.11 security issues CVE-2024-0450, CVE-2023-6597, CVE-2023-41105, CVE-2023-40217 and CVE-2023-24329.
- Fixed qtbase-opensource-src security issues CVE-2024-25580, CVE-2023-51714, CVE-2023-38197, CVE-2023-37369, CVE-2023-34410 and CVE-2023-24607.
- Fixed qemu security issues CVE-2024-3447, CVE-2024-3446, CVE-2024-26328, CVE-2024-26327, CVE-2024-24474, CVE-2023-6683, CVE-2023-5088, CVE-2023-3301, CVE-2023-3019, CVE-2024-3567, CVE-2023-6693, CVE-2023-42467, CVE-2021-3750 and CVE-2021-20255.
- Fixed pillow security issues CVE-2024-28219, CVE-2023-50447 and CVE-2023-44271.
- Fixed openssl security issues CVE-2024-0727, CVE-2023-6237, CVE-2023-6129 and CVE-2023-5678.
- Fixed curl security issues CVE-2024-2398, CVE-2024-2004, CVE-2024-0853, CVE-2023-46219 and CVE-2023-46218.
- Fixed libarchive security issue CVE-2024-26256.
- Fixed gnutls28 security issues CVE-2024-28835 and CVE-2024-28834.
- Fixed openvpn security issues CVE-2024-5594 and CVE-2024-28882.
- Fixed python-idna security issue CVE-2024-3651.
- Fixed krb5 security issues CVE-2024-37371 and CVE-2024-37370.
- Fixed libvpx security issue CVE-2024-5197.
- Fixed libndp security issue CVE-2024-5564.
- Fixed openssh security issue CVE-2024-6387.
- Fixed cups security issue CVE-2024-35235.
- Fixed expat security issues CVE-2024-28757, CVE-2023-52426 and CVE-2023-52425.
- Fixed glibc security issues CVE-2024-33602, CVE-2024-33601, CVE-2024-33600, CVE-2024-33599 and CVE-2024-2961.
- Fixed iperf3 security issue CVE-2024-26306.
- Fixed ntfs-3g security issue CVE-2023-52890.
- Fixed libuv1 security issue CVE-2024-24806.
- Fixed iwd security issue CVE-2024-28084.
- Fixed exfatprogs security issue CVE-2023-45897.
- Fixed opensc security issues CVE-2024-1454 and CVE-2023-5992.
- Fixed tpm2-tools security issues CVE-2024-29039 and CVE-2024-29038.
- Fixed bind9 security issues CVE-2023-6516, CVE-2023-5517, CVE-2023-50868, CVE-2023-50387 and CVE-2023-4408.
- Fixed giflib security issues CVE-2023-39742, CVE-2022-28506 and CVE-2021-40633.
- Fixed glib2.0 security issue CVE-2024-34397.
- Fixed ghostscript security issues CVE-2024-33871, CVE-2024-33870, CVE-2024-33869, CVE-2024-29510 and CVE-2023-52722.
- Fixed mysql-8.0 security issues CVE-2024-21102, CVE-2024-21096, CVE-2024-21087, CVE-2024-21069, CVE-2024-21062, CVE-2024-21060, CVE-2024-21054, CVE-2024-21047, CVE-2024-21013, CVE-2024-21009, CVE-2024-21008, CVE-2024-21000, CVE-2024-20998 and CVE-2024-20994.
- Fixed tiff security issues CVE-2023-3164, CVE-2023-6277, CVE-2023-6228 and CVE-2023-52356.
- Fixed vte2.91 security issue CVE-2024-37535.
- Fixed wget security issue CVE-2024-38428.

## Resolved Issues

- Removed x.drivers.modesetting.no_min_cursor_size registry key as function was removed.
- Fixed: Wrong assignment of socks proxy port
- Changed: Login mask for local login is shown on primary screen (instead of the first screen).
- Fixed: UMS connectors are shown only once in setup.
- Fixed screen lagging issue with Dell Latitude 7430
- Fixed Intel PSR configuration via IGEL registry
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Change settings for intel PSR (panel self refresh).`  |  `x.drivers.intel.psr`  |  [Default][Disable][Enable][Use only up to PSR1][Use up to PSR2]  |  *Default*  |

```
- Fixed: Proxy configuration issue in combination with AD/Kerberos
- Fixed application full screen behavior when another monitor is primary than the first.
- Fixed screen lock countdown-done command execution.
- Added access to advanced display configuration via desktop context menu

- **Citrix**

	- Screenshots are now enabled to be transferred from IgelOS to a Citrix session by copy'n'paste.

- **App Management**

	- Fixed: Showing error message on IGEL OS desktop if latest version can not be installed via auto update (dependency apps) due to not fulfilled requirements like Base System.

- **Network**

	- Fixed AD / Kerberos login name handling. By default the name is not expanded with the domain any more (e.g. user -> user@EXAMPLE.COM). To restore the old behavior, set the following parameter:
```

| Parameter | Registry | Value |
| ------ | ------ | ------ |
| `Expand user name` | `auth.login.expand_username` | enabled / **disabled** (default) |

```
	- Fixed network configuration on Hyper-V virtualization.
	- SCEP: Added a registry key for the case where the SCEP environment does not support certificate renewal in the SCEP sense, i.e. where starting over with the challenge password in the CSR is required.
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Renewal method`  |  `network.scepclient.cert%.renewal_method`  |  [Renewal][Start-over][Fallback to start-over]  |  *Renewal*  |

```
	- Fixed issue with e1000e network card not working with powersave settings.
	- Added new registry key to add drivers to blacklist for powersave settings
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `List of drivers seperated by space which have issues with powersave settings.`  |  `system.powersave.powertop_drivers_blacklist`  |  string  |  empty *Default*  |

```
- **Open VPN**

	- Removed unsupported message digest algorithms [RSA-MD5][RSA-SHA][RSA-SHA1][RSA-SHA1-2][RSA-RIPEMD160][RSA-MD4][RSA-SHA256][RSA-SHA384][RSA-SHA512][RSA-SHA224] in parameter sessions.openvpn%.vpnopts.auth. Use alternative parameter:
		 - RSA-MD5        =>   MD5
		 - RSA-SHA        =>   SHA
		 - RSA-SHA1       =>   SHA1
		 - RSA-SHA1-2     =>   SHA1-2
		 - RSA-RIPEMD160  =>   RIPEMD160
		 - RSA-MD4        =>   MD4
		 - RSA-SHA256     =>   SHA256
		 - RSA-SHA384     =>   SHA384
		 - RSA-SHA512     =>   SHA512
		 - RSA-SHA224     =>   SHA224

- **HID**

	- Fixed: Mouse no longer moved to middle of primary screen when switching the primary mouse button via input tray app.

- **Setup Assistant**

	- Fixed Setup Assistant manual time entry.

- **Custom Partition**

	- Fixed custom partition download by adding UMS trust-store certificates to the valid chain for download. Additionally the host name check was removed and more debug output is generated.
	- Improved custom partition handling on slow devices - to avoid timeout.
	- Fixed custom partition downloads with password when profile was created with UMS >= 12.02.100
		 - To fix already created / existing profiles (for earlier IGEL OS releases), it is necessary to set the `custom_partition.source%.crypt_password` parameter in registry.

- **Audio**

	- Fixed internal microphone on Lenovo ThinkPad L14 and L15 Gen4 (AMD).
	- Added registry keys to prevent automatic switch of bluetooth profile:
		 - For pulseaudio:
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Set pulseaudio auto switching headset to A2DP`  |  `multimedia.pulseaudio.daemon.module-bluetooth-autoswitch-to-a2dp`  |  bool  |  *enabled* (default) / disabled  |

```
		 - For pipewire:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Autoselection to headset profile`  |  `multimedia.pipewire.wireplumber.autoswitch-to-headset-profile`  |  bool  |  *enabled* (default) / disabled  |

```
	- Fixed headphone output at LG CQ601 jack.
	- Added registry key to enable / disable analog only profile in pipewire:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable analog only profile`  |  `multimedia.pipewire.wireplumber.enable-analog-only-profile`  |  bool  |  *enabled* (default) / disabled  |

```
- **Hardware**

	- Fixed wake up from suspend on HP Elite mt645 G8.
	- Fixed missing firmware file for intel 9462ngw WiFi chipset.
	- Fixed microphone mute function key on HP Elite mt645 G8.
	- Fixed microphone mute function key led on Lenovo ThinkPad L14 Gen5 Intel.

- **Remote Management**

	- Added automatic upgrade of valid UMS registration to Unified Protocol if the device was upgraded by the OSC remaining old settings.
	- Fixed fingerprint check during onboarding if root certificate of a public CA is imported into the UMS.
	- Fixed download of files beginning with a white space.
	- Fixed installing of TLS certificates assigned by the UMS into the web browser's CA certificates storage.

- **IGEL Desktop**

	- Network notifications are not shown anymore except for error messages.
	- Fixed: Set audio volume back to 100% after disabling overamplification.

- **Licensing**

	- Fixed issue with license is not detected on some devices.

- **Mobile Broadband**

	- Fixed: On devices supporting mobile broadband (physical) and eSim, an automatic switch to the physical SIM slot is performed if eSim has no profile assigned.

- **Virtualization**

	- Added clipboard support to allow copy and paste from VMware Hypervisor (vSphere) to IGEL OS 12 guest.

## Known Issues

- Automatic proxy configuration: PAC file URL does not support https scheme.
- Increased writeable cache partition size (by default). First boot with 12.4.x and newer may take more time (once) when updating from a 12.2.x or older base system app.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.

- **OSC Installer**

	- Deployment via PXE is not supported with 12.5.0 base system.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **WiFi**

	- Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- Lenovo L14 Gen5 Intel video codec errors (graphic glitches during accelerated video playback)
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	 - This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **Remote Management**

	- When deploying app signing certificate and app that depends on the certificate at the same time, the app installation may fail because the certificate might not have been deployed in time. As a workaround, deploying app signing certificates first, followed by installation of the corresponding app(s) short time after.

- **IGEL Desktop**

	- Connecting a new audio device during running audio playback / stream may result in failure of audio tray.
	- External display mode not functional on ThinkPad L14 Gen3 AMD
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- On-screen keyboard sporadically crashes when typing.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

----

## 2024-08-14 - [12.4.2 PR1 (Patch Release)](https://app.igel.com/app/base_system/12.4.2+1)

```
The new BUILD 12.4.2 PR1 for IGEL Workspace is ready.

These are the release notes published with that release:

Changelog for IGEL OS Base System @ 12.4.2 PR 1

Changes since: 12.4.2

## New Features

- **Hardware**

	- Added hardware support for Lenovo ThinkCentre M70q Gen5.
	- Added hardware support for Lenovo ThinkCentre M75q Gen5.

- **Licensing**

	- Added catalog entry for add-on license "IGEL Advanced Device Redirection"

## Resolved Issues

	- Fixed unpair functionality in bluetooth utility.

	- **Audio**

		- Fixed internal microphone on Lenovo ThinkPad L14 and L15 Gen4 (AMD).

## Known Issues

- Browser apps may not recognize custom certificates rolled out via UMS file transfer. The certificates are not correctly synchronized in the browser specific certificate stores/databases.
- Increased writeable cache partition size (by default). First boot with 12.4.x may take more time (once) when updating from a 12.2.x or older base system app.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **WiFi**

	- Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant*8

- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- Lenovo L14 Gen5 Intel video codec errors (graphic glitches during accelerated video playback)
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key x.drivers.swap_card0_with_card1 so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **IGEL Desktop**

	- Connecting a new audio device during running audio playback / stream may result in failure of audio tray.
	- External display mode not functional on ThinkPad L14 Gen3 AMD
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key windowmanager.wm0.variables.usecompositing is not configurable anymore.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- On-screen keyboard sporadically crashes when typing.

- Licensing

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

----

## 2024-07-18 - [12.4.2](https://app.igel.com/app/base_system/12.4.2)

```
The new BUILD 12.4.2 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.4.1

## New Features

- Added possibility to define post-session commands for generic processes in base_system.
```

|  Parameter  |  Registry   |  Type       |  Value      |  Range      |
| ------ | ------ | ------ | ------ | ------ |
|  `Ignore command lines`  |  `userinterface.postsession.process%.ignoredargs`  |  string  |  empty *Default*  |  |
|  `Activate generic base_system post-session command`  |  `userinterface.postsession.enabled`  |  bool  |  enabled / *disabled* (default)  |  |
|  `The post-session command to be executed`  |  `userinterface.postsession.command`  |  |  **  |  [Logoff][Shutdown][Enter custom command here]  |
|  `This session will have priority in executing the post-session command`  |  `userinterface.postsession.force`  |  bool  |  enabled / *disabled* (default)  |  |
|  `Process name`  |  `userinterface.postsession.process%.name`  |  string  |  empty *Default*  |  |
|  `Valid return codes`  |  `userinterface.postsession.process%.validrcs`  |  string  |  empty *Default*  |  |

```
- Added Chinese input support with Intelligent Pinyin method (experimental).

  - Enable Input Methods with parameter
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Keyboard Input Methods (experimental) | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.enable | false(default) / true |

```
  - Enable Pinyin method:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Chinese Intelligent Pinyin | User Interface>Input>Keyboard>Input Methods>Methods | userinterface.keyboard.ibus.general.preload-engine-libpinyin | false(default) / true |

```
  - Enable Bopomofo method:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Chinese Bopomofo | User Interface>Input>Keyboard>Input Methods>Methods | userinterface.keyboard.ibus.general.preload-engine-libbopomofo | false(default) / true |

```
  - Further properties:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Auto hide timeout | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.panel.auto-hide-timeout | 10000 (default) |
| Next Input method | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.general.hotkeys.triggers | <Super>space (default) |
| Candidates orientation | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.panel.lookup-table-orientation | vertical (default) / horizontal |
| Show property panel | User Interface>Input>Keyboard>Input Methods | userinterface.keyboard.ibus.panel.show | do not show (default) / hide automatically / always |

```
  - Intelligent Pinyin properties:
```

| Parameter | Setup | Registry | Value |
| ------ | ------ | ------ | ------ |
| Initial state Simplified Chinese | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-simplified-chinese | false / true(default) |
| Initial state Chinese | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-chinese | false / true(default) |
| Initial state full width | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-full | false(default) / true |
| Initial state full punctuations | User Interface>Input>Keyboard>Input Methods>Intelligent Pinyin | userinterface.keyboard.ibus.libpinyin.pinyin.init-full-punct | false / true(default) |

```
- Improved multisession support for post-session commands: In case multiple sessions run in parallel with a set post-session command, command is only triggered when all sessions are finished successfully.
  If session has the 'force' post-session command parameter set, the command is triggered immediately once the session is finished.

- **App Management**

	- Added: With the upcoming switch to bookworm as base for IGEL OS 12, a compatibility app was introduced for offering compatibility with all current released apps. If required, this app will automatically installed after the update to 12.5. A second reboot is needed after the update.
		 - With Base Sytem >= 12.4.2 the additional reboot is not needed as the compatibility app is directly installed with the Base System update.

- **Network**

	- Added Wake on LAN support via USB-C-to-LAN adapters
		- Activation by enabling any of the Wake on LAN settings of the LAN Interfaces
		- Only Wake on LAN from Suspend is supported

- **Setup Assistant**

	- Changed label of WiFi configuration dialog in Setup Assistant (Country or Region).

- **Hardware**

	- Added hardware support for LG gram 14ZT90R, 15ZT90R and 17ZT90R.
	- Improved power consumption on Lenovo ThinkPad L14 Intel Gen5.
	- Added hardware support for Lenovo ThinkPad L14 AMD Gen5.

- **SSO**

	- Added: Configurable list of allowed hosts for redirection:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `List of allowed hosts for redirection`  |  `auth.cloudidp.host_allowlist`  |  string  |  empty *Default*  |

```
	- Added a parameter to Entra ID SSO which allows to add additional scopes.
	- The OpenID Connect scope value for the authentication request is now configurable:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `OpenID Connect scope`  |  `auth.cloudidp.scope`  |  string  |  openid profile email *Default*  |

```
## Security Fixes

- Fixed libarchive security issue CVE-2024-26256.
- Fixed cups security issue CVE-2024-35235.
- Fixed expat security issues CVE-2024-28757, CVE-2023-52426 and CVE-2023-52425.
- Fixed iperf3 security issue CVE-2024-26306.
- Fixed ntfs-3g security issue CVE-2023-52890.
- Fixed libuv1 security issue CVE-2024-24806.
- Fixed iwd security issue CVE-2024-28084.
- Fixed exfatprogs security issue CVE-2023-45897.
- Fixed opensc security issues CVE-2024-1454 and CVE-2023-5992.
- Fixed tpm2-tools security issues CVE-2024-29039 and CVE-2024-29038.
- Fixed gdk-pixbuf security issue CVE-2022-48622.
- Fixed bind9 security issues CVE-2023-6516, CVE-2023-5517, CVE-2023-50868, CVE-2023-50387 and CVE-2023-4408.
- Fixed glibc security issues CVE-2024-33602, CVE-2024-33601, CVE-2024-33600 and CVE-2024-33599.
- Fixed giflib security issues CVE-2023-39742, CVE-2022-28506 and CVE-2021-40633.
- Fixed glib2.0 security issue CVE-2024-34397.
- Fixed ghostscript security issues CVE-2024-33871, CVE-2024-33870, CVE-2024-33869, CVE-2024-29510 and CVE-2023-52722.
- Fixed mysql-8.0 security issues CVE-2024-21102, CVE-2024-21096, CVE-2024-21087, CVE-2024-21069, CVE-2024-21062, CVE-2024-21060, CVE-2024-21054, CVE-2024-21047, CVE-2024-21013, CVE-2024-21009, CVE-2024-21008, CVE-2024-21000, CVE-2024-20998 and CVE-2024-20994.
- Fixed libndp security issue CVE-2024-5564.
- Fixed tiff security issue CVE-2023-3164.
- Fixed vte2.91 security issue CVE-2024-37535.
- Fixed python-idna security issue CVE-2024-3651.
- Fixed curl security issues CVE-2024-2398, CVE-2024-2004, CVE-2024-0853, CVE-2023-46219 and CVE-2023-46218.
- Fixed qemu security issues CVE-2024-3567, CVE-2024-3447, CVE-2024-3446, CVE-2024-26328, CVE-2024-26327, CVE-2023-6693, CVE-2023-6683, CVE-2023-42467, CVE-2023-3019, CVE-2021-3750 and CVE-2021-20255.
- Fixed libvpx security issue CVE-2024-5197.
- Fixed wget security issue CVE-2024-38428.
- Fixed openssh security issue CVE-2024-6387.

## Resolved Issues

- Fixed screen lock countdown-done command execution.
- Removed x.drivers.modesetting.no_min_cursor_size registry key as function was removed.

- **App Management**

	- Fixed: Showing error message on IGEL OS desktop if latest version can not be installed via auto update (dependency apps) due to not fulfilled requirements like Base System.

- **Setup Assistant**

	- Fixed Setup Assistant manual time entry.

- **Hardware**

	- Fixed microphone mute function key on HP Elite mt645 G8.
	- Fixed wake up from suspend on HP Elite mt645 G8.
	- Fixed microphone mute function key led on Lenovo ThinkPad L14 Gen5 Intel.

- **Remote Management**

	- Fixed download of files beginning with a white space.

## Known Issues

- Browser apps may not recognize custom certificates rolled out via UMS file transfer. The certificates are not correctly synchronized in the browser specific certificate stores/databases.
- Increased writeable cache partition size (by default). First boot with 12.4.x may take more time (once) when updating from a 12.2.x or older base system app.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- **Chromium**
	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **WiFi**

	- Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- Lenovo L14 Gen5 Intel video codec errors (graphic glitches during accelerated video playback)
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	 - This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **IGEL Desktop**

	- Connecting a new audio device during running audio playback / stream may result in failure of audio tray.
	- External display mode not functional on ThinkPad L14 Gen3 AMD
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- On-screen keyboard sporadically crashes when typing.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

----

## 2024-06-19 - [12.4.1 PR1 (Patch Release)](https://app.igel.com/app/base_system/12.4.1+1)

```
The new BUILD 12.4.1 PR1 for IGEL Workspace is ready.

These are the release notes published with that release:

Changes since: 12.4.1

## New Features

- Improved power consumption on Lenovo L14 Gen5 Intel.

- Setup Assistant:

    Changed label of WiFi configuration dialogue in Setup Assistant (Country or Region).

## Resolved Issues

- Fixed screen lock countdown-done command execution.

- Hardware

    Fixed microphone mute function key led on Lenovo L14 Gen5 Intel.
    Fixed microphone mute function key on HP mt645 G8.
    Fixed wake up from suspend on HP mt645 G8.

## Known Issues

- Browser apps may not recognize custom certificates rolled out via UMS file transfer. The certificates are not correctly synchronized in the browser specific certificate stores/databases.
- Increased writeable cache partition size (by default). First boot with 12.4.x may take more time (once) when updating from a 12.2.x or older base system app.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.

- Chromium

    Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- Network

    In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- WiFi

    Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray

- HID

    Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- Setup Assistant

    Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- Audio

    Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- Hardware

    Lenovo L14 Gen5 Intel video codec errors (graphic glitches during accelerated video playback)
    Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
    Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
    Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
    If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
    This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key x.drivers.swap_card0_with_card1 so the iGPU will become the Primary GPU. Connector names will be changed with that!
    Built-in fingerprint sensor is not supported on HP mt440 G3 and mt645 G7/G8.
    Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- IGEL Desktop

    Connecting a new audio device during running audio playback / stream may result in failure of audio tray.
    External display mode not functional on ThinkPad L14 Gen3 AMD
    Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key windowmanager.wm0.variables.usecompositing is not configurable anymore.
    If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
    On-screen keyboard sporadically crashes when typing.

- Licensing

    Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

-----

## 2024-05-31 - [12.4.1](readme12.4.1.txt)

```
The new BUILD 12.4.1 for IGEL Workspace is ready.

These are the release notes published with that release:
# Changes since: 12.4.0

## New Features

- Changed default of power saving settings for screen getting dimmed to 20% after 120 seconds inactivity.
```

|  Setup  |  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ | ------ |
|  `System > Power Options > Display > Brightness Reduction`  |  `On inactivity reduce to`  |  `x.xserver%.brightness_level_ac`  |  integer  |  20 *Default*  |
|  `System > Power Options > Display > Brightness Reduction`  |  `Reduce after`  |  `x.xserver%.brightness_on_ac`  |  integer  |  120 *Default*  |
|  `System > Power Options > Display > Brightness Reduction`  |  `Reduce after`  |  `x.xserver%.brightness_on_battery`  |  integer  |  120 *Default*  |

```

- Added further registry keys for influencing power consumption (Auto means active on all Lenovo devices with battery):
```

|  Parameter  |  Registry   |  Range      |  Value      |  Type       |
| ------ | ------ | ------ | ------ | ------ |
|  `Call idle actions on battery after this time of inactivity (greater 10 seconds, value 9 or lower is never)`  |  `system.powersave.idle_action_on_battery`  |  |  50 *Default*  |  integer  |
|  `Use powertop auto tune to reduce power usage`  |  `system.powersave.powertop_auto_tune`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Use laptop mode to reduce power usage`  |  `system.powersave.laptop_mode`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Clock down AMDGPU if system is idle (idle action time reached).`  |  `system.powersave.clock_down_amdgpu_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Clock down Intel GPU if system is idle (idle action time reached).`  |  `system.powersave.clock_down_i915_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Set Ryzen CPU to power save mode if system is idle (idle action time reached).`  |  `system.powersave.use_ryzenadj_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Set Intel CPU to power save mode if system is idle (idle action time reached).`  |  `system.powersave.use_energy_policy_on_idle`  |  [Auto][Enable][Disable]  |  *Auto*  |  |
|  `Call idle actions on AC after this time of inactivity (greater 10 seconds, value 9 or lower is never)`  |  `system.powersave.idle_action_on_ac`  |  |  50 *Default*  |  integer  |

```

- Updated kernel to version 6.6.22
- Added option to set hardware clock. The default, Auto, will look for Windows partitions and, if present, assume that Windows is installed and the real time clock is set to local time.
```

|  Setup  |  Parameter   |  Registry    |  Range  |
| ------ | ------ | ------ | ------ |
|  System > Time and Date  |  `HW clock timezone`   |  `system.time.hwclock_timezon`  |  [Auto (default)] [UTC] [localtime]  |

```

- Added: Strace and tcpdump debug tools are part of IGEL OS base system.
- Added usage of minimal cursor size in X11 which helps reducing power consumption on Intel devices.
 - Added Registry key to disable minimal cursor size quirk:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Disable minimal cursor size quirk.`  |  `x.drivers.modesetting.no_min_cursor_size`  |  bool  |  enabled / *disabled* (default)  |

```

- **OSC Installer**

	- Changed the size of the dummy partition from 1GB to 100MB or 10MB, depending on the storage capacity.
	- Added installation option `Force Legacy (non UEFI) boot`. If enabled, BIOS boot will be used for installed IGEL OS - even if OSC was started in EFI mode
	  - In OS 11 the option is known as `Force Legacy`.
	- Added new options for factory image creation:
	  - With the "Reset after first boot" option a deployed image can be tested and any change is resetted after boot.
	  -  With the "Automatically shutdown at first boot" option a deployed image does a self-check and automatically shuts down afterwards. A log file of this deployment self-check is written to the 1st partition.
	- Changed: Reduced size of 1st partition on UD Pocket - effective with new installations (via OSC) or factory deployment of 12.4.1 or later.

- **WiFi**

	- Added option for DHCP refresh after roaming (within the same network).
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Refresh DHCP after roaming`  |  `network.interfaces.wirelesslan.device0.roam_refresh_dhcp`  |  bool  |  enabled / *disabled* (default)  |

```

- **Print-Center**

	- Added print-center tray app to search and connect local or network printers. The tray app requires the CUPS printing app and uses Avahi to discover available network printers. For best results use CUPS printing app >= 1.2.0 older versions do not support auto discovery.
		 - New parameter were added to enable/disable the tray app and to enable/disable Avahi for auto discovery
```

|  Setup  |  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ | ------ |
|  `Apps > Avahi Daemon`  |  `Enable the Avahi daemon`  |  `app.avahi_daemon.enable`  |  boolean  |  true *default* / false  |
|  `User Interface > Desktop > Taskbar Items`  |  `Show print-center tray icon on desktop`  |  `userinterface.system_tray.printer.desktop`  |  boolean  |  true *default* / false  |
|  `User Interface  > Screenlock / Screensaver > Taskbar`  |  `Show print-center tray icon on screenlock`  |  `userinterface.system_tray.printer.lockscreen`  |  boolean  |  true / false *default*  |

```

- **Audio**

	- Changed: On first boot (after installation) all devices are set to 50% volume.

- **Hardware**

	- Added support for Quectel CAT16 WW SKU - EM160R-GL Gen2 and Quectel CAT 6 WW SKU - EM061K-GL on Lenovo ThinkPads L14 Intel/AMD Gen5 and L16 Intel/AMD Gen1
	- Added hardware support for Lenovo ThinkPad L14 Intel Gen5.
	- Added support for Poly Voyager Focus 2.
	- Added hardware support for HP Elite mt645 G8.
	- Changed energy savings settings for HP Elite mt645 G8.

- **Remote Management**

	- Added option to set rank of UMS connectors. UMS version 12.04.120 or later is required.
```

|  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ |
|  `connector type`   |  `system.remotemanager.connector%.type`           |  string                                |  ums/icg/*undefined*(default)      |
 
```

	- This parameter is set automaticly by UMS.
```

|  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ |
|  `Ranking of connectors`   |  `system.remotemanager.connectorranking`           |  string                                |  *no preference*(default) / prefer UMS /   prefer ICG  |

```

	-  If connectorranking is set to "prefer ICG", the rmagent tries to connect to an ICG and only connects to an UMS server, if no ICG is reachable or configured.
	-  If connectorranking is set to "prefer UMS", the rmagent tries to connect to an UMS and only connects to an ICG, if no UMS is reachable or configured.
	-  If connectorranking is set to "no preference", the rmagent connects randomly to any configured device-connector.

- **SSO**

	- Changed / renamed Azure AD IDP to Microsoft Entra ID.
	- Changed / improved error messages for SSO login.

## Security Fixes

- Fixed tiff security issues CVE-2023-6277, CVE-2023-6228 and CVE-2023-52356.
- Fixed libxml2 security issue CVE-2024-25062.
- Fixed python-cryptography security issue CVE-2023-50782.
- Fixed dnsmasq security issues CVE-2023-50868 and CVE-2023-50387.
- Fixed vim security issue CVE-2024-22667.
- Fixed nss security issues CVE-2023-6135, CVE-2023-5388 and CVE-2023-4421.
- Fixed shadow security issue CVE-2023-4641.
- Fixed glibc security issue CVE-2024-2961.
- Fixed gnutls28 security issue CVE-2024-28834.
- Fixed nghttp2 security issue CVE-2024-28182.
- Fixed pillow security issue CVE-2024-28219.
- Fixed less security issue CVE-2024-32487.
- Fixed xorg-server security issues CVE-2024-31080, CVE-2024-31081 and CVE-2024-31083.
- Added registry key to enable support for byteswapped clients, disabled by default for security reasons:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Enable support for byteswapped X clients.`  |  `x.xserver%.allowbyteswappedclients`  |  bool  |  enabled / *disabled* (default)  |

```

## Resolved Issues

- Fixed: UMS connectors are shown only once in setup.
- Fixed: Proxy configuration issue in combination with AD/Kerberos

- **Network**

	- Fixed network configuration on Hyper-V virtualization.

- **Custom Partition**

	- Improved custom partition handling on slow devices - to avoid timeout.
	- Fixed custom partition download by adding UMS trust-store certificates to the valid chain for download. Additionally the host name check was removed and more debug output is generated.

- **Hardware**

	- Fixed missing firmware file for intel 9462ngw WiFi chipset.

- **Remote Management**

	- Implemented automatic upgrade of a valid UMS registration to Unified Protocol if the device was upgraded by the IGEL OSC12 remaining old settings.
	- Fixed installing of TLS certificates assigned by the UMS into the web browser's CA certificates storage.

- **IGEL Desktop**

	- Fixed: Set audio volume back to 100% after disabling overamplification.

- **Mobile Broadband**

	- Fixed: On devices supporting mobile broadband (physical) and eSim, an automatic switch to the physical SIM slot is performed if eSim has no profile assigned.

## Known Issues

- Browser apps may not recognize custom certificates rolled out via UMS file transfer. The certificates are not correctly synchronized in the browser specific certificate stores/databases.
- Increased writeable cache partition size (by default). First boot with 12.4.x may take more time (once) when updating from a 12.2.x or older base system app.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **WiFi**

	- Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- L14 Gen5 video codec errors (graphic glitches during accelerated video playback)
	- L14 Gen5 mic mute function button LED will always stay on
	- L14 Gen5 display brightness can be completely turned off
	- L14 Gen5 Intel disconnect / reconnect of LAN takes unusal long
	- The suspend/resume functionality on HP mt645 G8 laptops is currently broken due to an incompatibility with recent BIOS versions and the Linux 6.6.x kernel. As a result, affected laptops won't resume or resume incompletely and have to be restarted.
	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock may fail.
	- Wake up from suspend via UMS does not work on HP mt645 G7 devices. Workaround: Disable system suspend and use shutdown instead.
	- If using 6 x 4K@60Hz monitors on HP t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	 - This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645 G7/G8.
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **IGEL Desktop**

	- Connecting a new audio device during running audio playback / stream may result in failure of audio tray.
	- External display mode not functional on ThinkPad L14 Gen3 AMD
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- On-screen keyboard sporadically crashes when typing.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

-----

## 2024-04-24 - [12.4.0](readme12.4.0.txt)

```
The new BUILD 12.4.0 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.3.0

## New Features

- Updated IGEL screensaver logo.
- Updated IGEL boot animation.
- Changed: Xorg.conf does not have any "Monitor" sections anymore, relying on Xorg's automatic detection.
- Updated kernel to version 6.6.16.
- Updated mesa to version 23.3.4.
- Added (enhanced) settings for kernel cmdline options

  - New registry keys:
```

| Parameter | Registry | Type | Value | Range |
| ------ | ------ | ------ | ------ | ------ |
| Set reboot kernel parameters. | system.kernel.bootparams.reboot |  | _Default_ | [Default][Bios][Triple][Kbd][Acpi][Efi][Pci] |
| Disable use of initial boot framebuffer. | system.kernel.bootparams.vga_off | bool | enabled / _disabled_ (default) |  |
| Set maximum allowed processor cstate. | system.kernel.bootparams.max_proc_cstate |  | _No limit_ | [No limit][1][2][3][4][5][6][7][8][9] |
| Enable debug output for i8042 driver. | system.kernel.bootparams.i8042.debug | bool | enabled / _disabled_ (default) |  |
| Do not use muxing for i8042 driver. | system.kernel.bootparams.i8042.nomux | bool | enabled / _disabled_ (default) |  |
| Disable use of PnP configuration for i8042 driver. | system.kernel.bootparams.i8042.nopnp | bool | enabled / _disabled_ (default) |  |
| Disable use of AUX loopback command for i8042 driver. | system.kernel.bootparams.i8042.noloop | bool | enabled / _disabled_ (default) |  |
| Ignore timeout signaled by controller for i8042 driver. | system.kernel.bootparams.i8042.notimeout | bool | enabled / _disabled_ (default) |  |
| Reset controller during init for i8042 driver. | system.kernel.bootparams.i8042.reset | bool | enabled / _disabled_ (default) |  |
| Set ACPI kernel parameters. | system.kernel.bootparams.acpi |  | _No setting_ | [No setting][Force][On][Off][Noirq][Strict][Rsdt][Copy_dsdt] |

```
  - Changed registry keys:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| Various PCI subsystem options | system.kernel.bootparams.pci | [Default][Conf Mechanism 1][Conf Mechanism 2][Disable multiple PCI domains][Disable use of MMCONFIG][Disable MSI][Ignore ACPI PCI host bridge window][Ignore ACPI IRQ routing][Route IRQ for all PCI devices] | _Default_ |
| Set maximum allowed cstate on intel cpus. | system.kernel.bootparams.max_cstate | [No limit][0][1][2][3][4][5][6] | _No limit_ |

```
- Updated IGEL logo within IGEL Setup Assistant
- Changed logo on default wallpaper.
- Added support for User Login History for login types AD/Kerberos, Single Sign-On (ID Provider) and Local User. If enabled, login and logoff events of corresponding types are logged in UMS.
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| System > Remote Management > Options | Log login and logoff events | system.remotemanager.log_authentication | *disabled* (default) / enabled |

```
- Added checkbox and corresponding text for accepting EULA on IGEL OS.
- Changed: Base system requires Citrix CWAL version 2311 or newer for Citrix Cloud login. Old libwebkit library is removed due to security reasons.
- Added / enhanced post session command support: Besides Logoff and Shutdown, customized commands can be configured.

- **OSC Installer**

	- Added possibility to create a minimal (self-extracting / expanding) factory image with the OSC installer.

- **Network**

	- SCEP: Improved handling of client certificate subject change (particularly if the hostname is part of the subject). Registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Hostname change handling`  |  `network.scepclient.cert%.hostname_change_handling`  |  [Ignore][Reset]  |  *Ignore*  |

```
	- A notification is shown, when SCEP server is reachable but certificate renewal fails. The notification includes any deviation of the desired subject from the old one.
	- Added check if BIOS has Wake-on-LAN disabled. If disabled, it is not recommended to configure network interface to use WoL. This check is only supported / possible on Lenovo devices with official IGEL OS hardware support. Parameter:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Respect the BIOS WoL setting so if disabled reflect this for the linux network devices settings.` | `network.interfaces.respect_bios_wol_setting` | bool | *enabled* (default) / disabled |

```
	- Added: The`Automatic switch of network connection` parameter (network.applet.wireless.enable_wifi_auto_switch) is renamed and handles Ethernet, WiFi and Mobile Broadband connections. Furthermore, the parameter was moved to a new section in Setup: `Network > Common Settings`, together with `Computer Name` (network.dns.hostname) and `Host List` (network.hosts%).
	- Added support for MACsec with preshared key. NetworkManager currently requires that the CAK consists of 32 hexadecimal digits and the CKN consists of 64 hexadecimal digits.

- **Audio**

	- Added input overamplification parameter to complement the existing overamplification parameter.
```

|  Setup  |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `Devices > Audio > Options`  |  `Enable input volume overamplification`  |  `userinterface.sound.input_overamplification`  |  bool  |  enabled / *disabled* (default)  |

```
	- Added new Audio tray app. The Sound Preferences dialog is not available anymore.
```

|  Setup  |  Parameter  |  Registry   |  Type      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `User Interface > Desktop > Taskbar Items`  |  `Show audio tray icon on desktop`  |  `userinterface.system_tray.audio.desktop`  |  bool  |  *enabled (default)*/disabled  |

```
- **Hardware**

	- Added support for Lenovo USB-C to Ethernet Adapter
	- Added driver for Intel EC1000R gigabit network adapter.
	- Added hardware support for Lenovo ThinkPad L13 Intel Gen4.
	- Validated 256GB 2230 PCIe NVMe module for HP t550 and t655.
	- Added WWAN support on HP mt440 device with BIOS v1.08.00 and Intel XMM7560 module Firmware v1.16.48.
	- Added hardware support for Lenovo ThinkPad L13 AMD Gen4.

- **Remote Management**

	- Added support for system-wide proxy configuration.
	- Added compatibility for remote management via F5 Reverse Proxy / SSL Offloading (requires UMS 12.04.100 or later).
	- Added compatibility for remote management via Microsoft's Azure Application Gateway (requires UMS 12.04.100 or later).
	- Added: RSA-4096 key is created as device key by default. The key type can be changed via IGEL setup:
```

|  Registry    |  Value       |
| ------ | ------ |
|  `system.remotemanager.device_key_type`  |  *RSA-4096* (default) / EC-P521R1  |

```
- **IGEL Desktop**

	- Replaced Display Switcher with new Display Tray App.
```

|  Setup  |  Parameter  |  Registry   |  Type      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `User Interface > Desktop > Taskbar Items`  |  `Show display tray icon on desktop`  |  `userinterface.system_tray.display.desktop`  |  bool  |  *enabled (default)*/disabled  |

```
	- Added switch for changing display modes: Custom, External, Internal and Mirror.
	- Technically reworked monitor handling. Monitors are now identified by their EDID data.
	- Changed: Tray Apps are used in login and lock screen. Configurable on setup page `User Interface > Screenlock / Screensaver > Taskbar`:
```

|  Parameter  |  Registry   |  Type      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Show input settings tray icon on lockscreen`  |  `userinterface.system_tray.input.lockscreen`  |  bool  |  enabled/*disabled (default)*  |
|  `Show battery tray icon on lockscreen`  |  `userinterface.system_tray.battery.lockscreen`  |  bool  |  *enabled (default)*/disabled  |
|  `Show UMS connection status tray icon on lockscreen`  |  `userinterface.system_tray.ums_status.lockscreen`  |  bool  |  *enabled (default)*/disabled  |
|  `Show ethernet connection status tray icon on lockscreen`  |  `userinterface.system_tray.lan.lockscreen`  |  bool  |  *enabled (default)*/disabled  |
|  `Show wifi connection status tray icon on lockscreen`  |  `userinterface.system_tray.wifi.lockscreen`  |  bool  |  *enabled (default)*/disabled  |
|  `Show mobile-broadband connection status tray icon on lockscreen`  |  `userinterface.system_tray.mobile_broadband.lockscreen`  |  bool  |  *enabled (default)*/disabled  |
|  `Show audio tray icon on lockscreen`  |  `userinterface.system_tray.audio.lockscreen`  |  bool  |  enabled/*disabled (default)*  |

```
	- Changed default values for taskbar and icon position, new defaults are:
```

|  Setup   |  Parameter   |  Registry    |  Type        |  Value       |
| ------ | ------ | ------ | ------ | ------ |
|  User Interface > Desktop > Taskbar  |  `Monitor`        |  `windowmanager.wm0.variables.taskbarxineramamonitor`              |  range                            |   *[Primary monitor] (default)* [1st monitor] [2nd monitor] [3rd monitor] [4th monitor] [5th monitor] [6th monitor] [7th monitor] [8th monitor] |
|  User Interface > Desktop  |  `Monitor for Desktop Icons`        |  `windowmanager.wm0.variables.desktopxineramamonitor`              |  range                            |   [All monitors] *[Same as taskbar] (default)* [1st monitor] [2nd monitor] [3rd monitor] [4th monitor] [5th monitor] [6th monitor] [7th monitor] [8th monitor] |

```
- **Mobile Broadband**

	- Added Quectel EM05-G support for Lenovo ThinkPad L13 AMD Gen4 and L13 Intel Gen4.
	- Added regional support with Quectel EM05-G for US SIM cards on supported Lenovo ThinkPad devices.
	- Added option to establish Mobile Broadband connection automatically.
```

|  Setup  | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
|  Network > Mobile Broadband  | `Enable automatically connect` | `network.interfaces.mobile_broadband.auto_connect` | bool | *enabled* (default) / disabled |

```
	- Added roaming parameter for WWAN connection.
```

|  Setup  | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
|  Network > Mobile Broadband  | `Roaming` | `network.interfaces.mobile_broadband.roaming` | bool | *enabled* (default) / disabled |

```
	- Added configurable request for entering PIN of SIM-card within the Mobile Broadband tray app.
```

|  Setup  | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
|  Network > Mobile Broadband  | `Allow changing the request for the PIN of the SIM-card after boot in the tray application` | `network.interfaces.mobile_broadband.changing_pin_request_allowed` | bool | *enabled* (default) / disabled |

```
	- Changed: Mobile Broadband (network.interfaces.mobile_broadband.enabled) is now enabled per default (configurable on setup page `Network > Mobile Broadband`).
	- The `Automatic switch of network connection` parameter (network.applet.wireless.enable_wifi_auto_switch) now handles the automatic blocking and unblocking not only for WiFi but also for Mobile Broadband connections. In Setup the parameter was moved to a new section `Network > Common Settings`, along with `Computer Name` (network.dns.hostname) and `Host List` (network.hosts%).
	- Added reworked Tray App for Mobile Broadband support.
```

|  Setup  |  Parameter  |  Registry   |  Type      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `User Interface > Desktop > Taskbar Items`  |  `Show mobile-broadband connection status tray icon on desktop`  |  `userinterface.system_tray.mobile_broadband.desktop`  |  bool  |  *enabled (default)*/disabled  |

```
	- Added: Mobile internet Access Point Name with username and password can be defined on setup page `Network > Mobile Broadband`. This APN has higher priority than any auto-detected provider.
	- Added configurable permission to change PIN of SIM-card within Mobile Broadband Tray App.
```

|  Setup  | Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ | ------ |
|  Network > Mobile Broadband  | `Allow changing the PIN of the SIM-card in the tray application` | `network.interfaces.mobile_broadband.changing_pin_allowed` | bool | *enabled* (default) / disabled |

```
	- Added: Possibilty to unlock SIM card with PUK (if needed).

- **SSO**

	- Added support for automatical Single Sign-on (SSO) login with given user credentials. All our Identity Providers except the generic OpenID Connect provider are supported.
```

|  Setup      |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  Security > Logon > Single Sign-on  |  `Password for autologin`  |  `auth.cloudidp.password`  |  string  |  empty *Default*  |
|  Security > Logon > Single Sign-on  |  `Automatically perform login`  |  `auth.cloudidp.autologin`  |  bool  |  enabled / *disabled* (default)  |
|  Security > Logon > Single Sign-on  |  `Username for autologin`  |  `auth.cloudidp.username`  |  string  |  empty *Default*  |

```
	- Added password-less guest-user login with limited access to applications. Each application session can be made available in normal user login, guest login, or both with Registry parameters sessions.<instance>.login_method or app.<app-name>.sessions.<instance>.login_method - requires Chromium Browser 120.0.6099.216 Build 5.0 or later.
```

|  Setup  |  Parameter  |  Registry  |  Value  |
| ------ | ------ | ------ | ------ |
|  Security > Logon > Guest |  Present session to  |  `sessions.<instance>.login_method` <br> `app.<app-name>.sessions.<instance>.login_method`  |  "User" (default) / "Guest" / "All"  |

```
	- This is the default for any session including app sessions. Latter ones inherit to `app.<app-name>.sessions.<app_%_or_instance#>.login_method`. Standard sessions inherit to `sessions.<name_%_or_instance#>.login_method`.
	- Choose applications to be available in a guest session by setting the above parameters to 'Guest' or 'All'. On command-line usage of nodelist sessions to get a currently defined list of sessions.

## Security Fixes

- Fixed libssh2 security issue CVE-2023-48795.
- Fixed openssh security issues CVE-2023-51385, CVE-2023-51384 and CVE-2023-48795.
- Fixed libminizip1 security issue CVE-2023-45853
- Fixed vim-tiny security issues CVE-2022-1725, CVE-2022-1771, CVE-2022-1897, CVE-2022-2000, CVE-2023-46246, CVE-2023-48231, CVE-2023-48233, CVE-2023-48234, CVE-2023-48235, CVE-2023-48236 and CVE-2023-48237
- Fixed glibc security issues CVE-2023-4813 and CVE-2023-4806.
- Fixed nghttp2 security issue CVE-2023-44487.
- Fixed perl security issue CVE-2023-47038.
- Fixed poppler security issues CVE-2022-38349, CVE-2022-37052, CVE-2022-37051, CVE-2022-37050 and CVE-2020-23804.
- Fixed python3.8 security issue CVE-2023-40217.
- Fixed python-cryptography security issue CVE-2023-23931.
- Fixed sqlite3 security issue CVE-2023-7104.
- Fixed tiff security issues CVE-2023-3576 and CVE-2022-40090.
- Fixed tar security issue CVE-2023-39804.
- Updated gst-plugins-base1.0 packages:
  - gstreamer1.0-alsa from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
  - gir1.2-gst-plugins-base-1.0 from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
  - gstreamer1.0-gl from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
  - gstreamer1.0-plugins-base from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
  - gstreamer1.0-x from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
  - libgstreamer-gl1.0-0 from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
  - libgstreamer-plugins-base1.0-0 from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- Updated gstreamer1.0-libav from 1.22.7-1igel1701247613 to 1.22.9-1igel1707166316 version
- Updated gst-omx packages:
  - gstreamer1.0-omx-generic from 1.22.4-1igel1690182724 to 1.22.8-1igel1704883480 version
  - gstreamer1.0-omx-bellagio-config from 1.22.4-1igel1690182724 to 1.22.8-1igel1704883480 version
- Fixed gst-plugins-bad1.0 security issue CVE-2024-0444.
- Updated gst-plugins-good1.0 packages:
  - gstreamer1.0-plugins-good from 1.22.6-1+b1igel1701245188 to 1.22.9-1igel1707141628 version
  - gstreamer1.0-pulseaudio from 1.22.6-1+b1igel1701245188 to 1.22.9-1igel1707141628 version
- Updated gst-plugins-ugly1.0 packages:
  - gstreamer1.0-plugins-ugly-asf from 1.22.6-1igel1701246116 to 1.22.9-1igel1707142312 version
  - gstreamer1.0-plugins-ugly-x264 from 1.22.6-1igel1701246116 to 1.22.9-1igel1707142312 version
- Updated gstreamer1.0-vaapi from 1.22.6-1igel1701247435 to 1.22.9-1igel1707161592 version JIRA LX8-8432
- Updated gstreamer1.0 packages:
  - libgstreamer1.0-0 from 1.22.6-1igel1701244342 to 1.22.9-1+b1igel1707141080 version
  - gir1.2-gstreamer-1.0 from 1.22.6-1igel1701244342 to 1.22.9-1+b1igel1707141080 version
  - gstreamer1.0-tools from 1.22.6-1igel1701244342 to 1.22.9-1+b1igel1707141080 version
- Fixed gnutls28 security issue CVE-2024-0553:
  - libgnutls30 from 3.6.13-2ubuntu1.9 to 3.6.13-2ubuntu1.10 version (security update)
  - libgnutls-openssl27 from 3.6.13-2ubuntu1.9 to 3.6.13-2ubuntu1.10 version (security update)
- Fixed openldap security issues CVE-2023-2953:
  - libldap-2.4-2 from 2.4.49+dfsg-2ubuntu1.9 to 2.4.49+dfsg-2ubuntu1.10 version (security update)
  - ldap-utils from 2.4.49+dfsg-2ubuntu1.9 to 2.4.49+dfsg-2ubuntu1.10 version (security update)
  - libldap-common from 2.4.49+dfsg-2ubuntu1.9 to 2.4.49+dfsg-2ubuntu1.10 version (security update)
- Fixed xz-utils security issue CVE-2022-1271.
- Fixed mysql-8.0 security issues CVE-2024-20985, CVE-2024-20984, CVE-2024-20983, CVE-2024-20982, CVE-2024-20981, CVE-2024-20978, CVE-2024-20977, CVE-2024-20976, CVE-2024-20974, CVE-2024-20973, CVE-2024-20972, CVE-2024-20971, CVE-2024-20970, CVE-2024-20969, CVE-2024-20967, CVE-2024-20966, CVE-2024-20965, CVE-2024-20964, CVE-2024-20963, CVE-2024-20962, CVE-2024-20961 and CVE-2024-20960.
- Fixed openssl security issues CVE-2024-0727 and CVE-2023-5678.
- Fixed paramiko security issue CVE-2023-48795.
- Fixed pillow security issues CVE-2023-50447 and CVE-2023-44271.
- Fixed pam security issue CVE-2024-22365.
- Fixed webkit2gtk security issues CVE-2024-23222, CVE-2024-23213, CVE-2024-23206, CVE-2023-42833, CVE-2023-40414 and CVE-2014-1745.
- Fixed zlib security issues CVE-2023-45853, CVE-2022-37434 and CVE-2018-25032.
- Updated ca-certificates.
- Added registry key to prevent terrapin attack (mitigation is not active as default) on the SSH server:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| Disable weak MACs and Chipers to prevent terrapin attack. | network.ssh_server.enable_terrapin_mitigation | bool | enabled / _disabled_ (default) |

```
- Added registry key to prevent terrapin attack (mitigation is not active as default) on the SSH client:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| Disable weak MACs and Chipers to prevent terrapin attack. | network.ssh_client.enable_terrapin_mitigation | bool | enabled / _disabled_ (default) |

```
- Fixed a privilege escalation issue in the starter license. Acknowledgements to Zack Didcott for responsible disclosure.
- Fixed a privilege escalation in setup_cmd utility.
- For security reasons the accessory 'Network Tools' is enforced to run with Administrator (root) privileges only. Therefore, parameter 'Password protection on page Accessories>Network Tools was removed.
- Updated Bluez to version 5.71-1 to fix CVE-2023-45866.
- Removed custom command selection from application start dialog of file manager to prevent the execution of arbitrary commands by user.

- **X server**

	- Fixed xorg-server security issues CVE-2024-21886, CVE-2024-21885, CVE-2024-0409, CVE-2024-0408, CVE-2024-0229 and CVE-2023-6816.
	- Fixed xorg-server security issues CVE-2023-6478 and CVE-2023-6377.

## Resolved Issues

- Fixed browser certificates could not be loaded.
- More logs in the custom partition
- Also added trust-store certificates from UMS, to the valid chain for download
- Remove check of host name
- In cases where the APP Portal is unreachable the user will be informed when trying to open the local APP Portal app
- Fixed Post Session shutdown command not working.

- **Network**
	- Fixed respecting NTP server from DHCP

- **WiFi**
	- Added registry key to switch between 8852be and rtw_8852be WiFi driver. Switching to 8852be driver possibly fixes some WiFi issues. (Auto uses 8852be on HP mt645 G7).
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| Use 8852be driver instead of rtw_8852be for WLAN. | network.drivers.realtek.use_8852be | [Auto][Yes][No] | _Auto_ |

```
	- Added options for configuration of rtw89core and rtw89pci kernel modules (used e.g by the rtw_8852be driver).
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  disable_ps_mode  |  network.drivers.rtw89core.options.disable_ps_mode  |  bool  |  _enabled_ (default) / disabled  |
|  disable_clkreq  |  network.drivers.rtw89pci.options.disable_clkreq  |  bool  |  _enabled_ (default) / disabled  |
|  disable_aspm_l1  |  network.drivers.rtw89pci.options.disable_aspm_l1  |  bool  |  _enabled_ (default) / disabled  |
|  disable_aspm_l1ss  |  network.drivers.rtw89pci.options.disable_aspm_l1ss  |  bool  |  _enabled_ (default) / disabled  |

```
- **HID**

	- Fixed touchscreen calibration issues when multiple monitors are connected.

- **Custom Partition**
	- Fixed custom partition downloads with password when profile was created with UMS >= 12.02.100
		 - To fix already created / existing profiles (for earlier IGEL OS releases), it is necessary to set the `custom_partition.source%.crypt_password` parameter in registry.

- **Driver**
	- Fixed: Certain bluetooth devices with Mediatek-based devices were not functional.

- **VirtualBox**
	- Fixed mouse offset if using multi-monitor setup as a VirtualBox guest.

- **Audio**

	- Added parameter to disable timer scheduling in pulseaudio module-udev-detect.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| Disable timer scheduling for module-udev | multimedia.pulseaudio.daemon.disable-module-udev-tsched | [auto][true][false] | *auto* |

```
- **Remote Management**

	- Custom device attributes can now be showed and changed as user.
	- Added missing rmagent-devattrs-reset command.
	- Fixed UMS file upload that also renames the file at the destination location. Considering that change / fix, it is recommended to check if UMS file upload works as expected.
	- Fixed fingerprint check during ICG onboarding, this was impossible if the CA chain contains more than one public CA.
	- Fixed setup parameters userinterface.shutdown_dialog.allow_cancel, userinterface.shutdown_dialog.disable_dialog, userinterface.rmagent.cancel_usermessage and userinterface.rmagent.enable_usermessage.
	- Fixed enumeration of a range of a device attribute of type range (list).

- **IGEL Desktop**
	- The Igel-System-Tray icons are now correctly colored black or white according to the set theme.

- **SSO**

	- Added registry key to define a semicolon separated list of allowed hostnames
	for URL-redirections during the SSO login view:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `List of allowed hosts for redirection`  |  `auth.cloudidp.host_allowlist`  |  string  |  empty *Default*  |

```
## Known Issues

- Browser apps may not recognize custom certificates rolled out via UMS file transfer. The certificates are not correctly synchronized in the browser specific certificate stores/databases.
- Increased writeable cache partition size (by default). First boot with 12.4.x may take more time (once) when updating from a 12.2.x or older base system app.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **WiFi**

	- Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray

- **HID**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Setup Assistant**

	- Timezone auto-detection is currently not functional (due to discontinued location service). The timezone must be set manually (as interims / alternative solution).

- **Audio**

	- Headset mic via jack is not working on LG 27CN650 and LG 34CN650.

- **Hardware**

	- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
	- Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock can fail.
	- Wake up from suspend via UMS does not work on HP mt645 devices. Workaround: Disable system suspend and use shutdown instead.
	- If using 6 x 4K@60Hz monitors on a t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration). Possible solution: Increasing the VRAM size of the iGPU to 2048MiB in BIOS (maybe 1024MiB may also work) and activate IGEL registry key `x.drivers.swap_card0_with_card1` so the iGPU will become the Primary GPU. Connector names will be changed with that!
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645.
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **IGEL Desktop**

	- Connecting a new audio device during running audio playback / stream may result in failure of audio tray.
	- External display mode not functional on ThinkPad L14 Gen3 AMD
	- Disabled compositing (transparency effects) in window manager to circumvent issues with screen lock. Registry key `windowmanager.wm0.variables.usecompositing` is not configurable anymore.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- On-screen keyboard sporadically crashes when typing.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

-----

## 2024-03-21 - [12.3.2](readme12.3.2.txt)

```
The new BUILD 12.3.2 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.3.1

## New Features

- Updated IGEL screensaver logo.
- Updated IGEL logo within IGEL Setup Assistant
- Updated IGEL boot animation.
- Added checkbox and corresponding text for accepting EULA on IGEL OS.
- **Network**
	- Added check if BIOS has Wake-on-LAN disabled. If disabled, it is not recommended to configure network interface to use WoL. This check is only supported / possible on Lenovo devices with official IGEL OS hardware support. Parameter:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Respect the BIOS WoL setting so if disabled reflect this for the linux network devices settings.` | `network.interfaces.respect_bios_wol_setting` | bool | *enabled* (default) / disabled |

```
- SCEP: Improved handling of client certificate subject change (particularly if the hostname is part of the subject). Registry key:
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Hostname change handling`  |  `network.scepclient.cert%.hostname_change_handling`  |  [Ignore][Reset]  |  *Ignore*  |

```
	- A notification is shown, when SCEP server is reachable but certificate renewal fails. The notification includes any deviation of the desired subject from the old one.

- **Hardware**

	- Added support for Lenovo USB-C to Ethernet Adapter
	- Added WWAN support on HP mt440 device with BIOS v1.08.00 and Intel XMM7560 module Firmware v1.16.48.

- **Remote Management**

	- Added compatibility for remote management via Microsoft's Azure Application Gateway (requires UMS 12.04.100 or later).
	- Added compatibility for remote management via F5 Reverse Proxy / SSL Offloading (requires UMS 12.04.100 or later).
	- Added support for system-wide proxy configuration.
	- Added: RSA-4096 key is created as device key by default. The key type can be changed via IGEL setup:
```

|  Registry    |  Value       |
| ------ | ------ |
|  `system.remotemanager.device_key_type`  |  *RSA-4096* (default) / EC-P521R1  |

```
- **SSO**

	- Added support for automatical Single Sign-on (SSO) login with given user credentials. All our Identity Providers except the generic OpenID Connect provider are supported.
```

|  Setup      |  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  Security > Logon > Single Sign-on  |  `Password for autologin`  |  `auth.cloudidp.password`  |  string  |  empty *Default*  |
|  Security > Logon > Single Sign-on  |  `Automatically perform login`  |  `auth.cloudidp.autologin`  |  bool  |  enabled / *disabled* (default)  |
|  Security > Logon > Single Sign-on  |  `Username for autologin`  |  `auth.cloudidp.username`  |  string  |  empty *Default*  |

```
	- Added password-less guest-user login with limited access to applications. Each application session can be made available in normal user login, guest login, or both with Registry parameters sessions.<instance>.login_method or app.<app-name>.sessions.<instance>.login_method - requires Chromium Browser 120.0.6099.216 Build 5.0 or later.
```

|  Setup  |  Parameter  |  Registry  |  Value  |
| ------ | ------ | ------ | ------ |
|  Security>Logon>Guest |  Present session to  |  `sessions.<instance>.login_method` <br> `app.<app-name>.sessions.<instance>.login_method`  |  "User" (default) / "Guest" / "All"  |

```
	- This is the default for any session including app sessions. Latter ones inherit to `app.<app-name>.sessions.<app_%_or_instance#>.login_method`. Standard sessions inherit to `sessions.<name_%_or_instance#>.login_method`.
	- Choose applications to be available in a guest session by setting the above parameters to 'Guest' or 'All'. On command-line usage of nodelist sessions to get a currently defined list of sessions.

## Security Fixes

- Added registry key to prevent terrapin attack (mitigation is not active as default) on the SSH client:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| Disable weak MACs and Chipers to prevent terrapin attack. | network.ssh_client.enable_terrapin_mitigation | bool | enabled / _disabled_ (default) |

```
- Updated gst-plugins-base1.0 packages:
- gstreamer1.0-alsa from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- gir1.2-gst-plugins-base-1.0 from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- gstreamer1.0-gl from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- gstreamer1.0-plugins-base from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- gstreamer1.0-x from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- libgstreamer-gl1.0-0 from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- libgstreamer-plugins-base1.0-0 from 1.22.6-1igel1701244602 to 1.22.9-1igel1707141227 version
- Updated gstreamer1.0-libav from 1.22.7-1igel1701247613 to 1.22.9-1igel1707166316 version
- Updated gst-omx packages:
- gstreamer1.0-omx-generic from 1.22.4-1igel1690182724 to 1.22.8-1igel1704883480 version
- gstreamer1.0-omx-bellagio-config from 1.22.4-1igel1690182724 to 1.22.8-1igel1704883480 version
- Fixed gst-plugins-bad1.0 security issue CVE-2024-0444.
- Updated gst-plugins-good1.0 packages:
- gstreamer1.0-plugins-good from 1.22.6-1+b1igel1701245188 to 1.22.9-1igel1707141628 version
- gstreamer1.0-pulseaudio from 1.22.6-1+b1igel1701245188 to 1.22.9-1igel1707141628 version
- Updated gst-plugins-ugly1.0 packages:
- gstreamer1.0-plugins-ugly-asf from 1.22.6-1igel1701246116 to 1.22.9-1igel1707142312 version
- gstreamer1.0-plugins-ugly-x264 from 1.22.6-1igel1701246116 to 1.22.9-1igel1707142312 version
- Updated gstreamer1.0-vaapi from 1.22.6-1igel1701247435 to 1.22.9-1igel1707161592 version JIRA LX8-8432
- Updated gstreamer1.0 packages:
- libgstreamer1.0-0 from 1.22.6-1igel1701244342 to 1.22.9-1+b1igel1707141080 version
- gir1.2-gstreamer-1.0 from 1.22.6-1igel1701244342 to 1.22.9-1+b1igel1707141080 version
- gstreamer1.0-tools from 1.22.6-1igel1701244342 to 1.22.9-1+b1igel1707141080 version
- Fixed gnutls28 security issue CVE-2024-0553:
- libgnutls30 from 3.6.13-2ubuntu1.9 to 3.6.13-2ubuntu1.10 version (security update)
- libgnutls-openssl27 from 3.6.13-2ubuntu1.9 to 3.6.13-2ubuntu1.10 version (security update)
- Fixed openldap security issues CVE-2023-2953:
- libldap-2.4-2 from 2.4.49+dfsg-2ubuntu1.9 to 2.4.49+dfsg-2ubuntu1.10 version (security update)
- ldap-utils from 2.4.49+dfsg-2ubuntu1.9 to 2.4.49+dfsg-2ubuntu1.10 version (security update)
- libldap-common from 2.4.49+dfsg-2ubuntu1.9 to 2.4.49+dfsg-2ubuntu1.10 version (security update)
- Fixed xz-utils security issue CVE-2022-1271.
- Fixed mysql-8.0 security issues CVE-2024-20985, CVE-2024-20984, CVE-2024-20983, CVE-2024-20982, CVE-2024-20981, CVE-2024-20978, CVE-2024-20977, CVE-2024-20976, CVE-2024-20974, CVE-2024-20973, CVE-2024-20972, CVE-2024-20971, CVE-2024-20970, CVE-2024-20969, CVE-2024-20967, CVE-2024-20966, CVE-2024-20965, CVE-2024-20964, CVE-2024-20963, CVE-2024-20962, CVE-2024-20961 and CVE-2024-20960.
- Fixed openssl security issues CVE-2024-0727 and CVE-2023-5678.
- Fixed paramiko security issue CVE-2023-48795.
- Fixed pillow security issues CVE-2023-50447 and CVE-2023-44271.
- Fixed pam security issue CVE-2024-22365.
- Fixed webkit2gtk security issues CVE-2024-23222, CVE-2024-23213, CVE-2024-23206, CVE-2023-42833, CVE-2023-40414 and CVE-2014-1745.
- Fixed zlib security issues CVE-2023-45853, CVE-2022-37434 and CVE-2018-25032.
- Updated ca-certificates.
- Removed custom command selection from application start dialog of file manager to prevent the execution of arbitrary commands by user.
- Fixed a privilege escalation in setup_cmd utility.
- Added registry key to prevent terrapin attack (mitigation is not active as default) on the SSH server:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| Disable weak MACs and Chipers to prevent terrapin attack. | network.ssh_server.enable_terrapin_mitigation | bool | enabled / _disabled_ (default) |

```
- **X server**

	- Fixed xorg-server security issues CVE-2024-21886, CVE-2024-21885, CVE-2024-0409, CVE-2024-0408, CVE-2024-0229 and CVE-2023-6816.

## Resolved Issues

- Fixed browser certificates could not be loaded.

- **WiFi**

	- Added options for rtw89core and rtw89pci kernel modules (used e.g by the rtw_8852be driver) configurable.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  disable_ps_mode  |  network.drivers.rtw89core.options.disable_ps_mode  |  bool  |  _enabled_ (default) / disabled  |
|  disable_clkreq  |  network.drivers.rtw89pci.options.disable_clkreq  |  bool  |  _enabled_ (default) / disabled  |
|  disable_aspm_l1  |  network.drivers.rtw89pci.options.disable_aspm_l1  |  bool  |  _enabled_ (default) / disabled  |
|  disable_aspm_l1ss  |  network.drivers.rtw89pci.options.disable_aspm_l1ss  |  bool  |  _enabled_ (default) / disabled  |

```
- **VirtualBox**

	- Fixed mouse offset if using multi-monitor setup as a VirtualBox guest.

- **Remote Management**

	- Fixed onboarding via ICG server using a public CA as root of the trust chain.
	- Added missing rmagent-devattrs-reset command.
	- Fixed enumeration of a range of a device attribute of type range (list).
	- Fixed setup parameters userinterface.shutdown_dialog.allow_cancel, userinterface.shutdown_dialog.disable_dialog, userinterface.rmagent.cancel_usermessage and userinterface.rmagent.enable_usermessage.

- **SSO**

	- Added registry key to define a semicolon separated list of allowed hostnames
	for URL-redirections during the SSO login view:
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `List of allowed hosts for redirection`  |  `auth.cloudidp.host_allowlist`  |  string  |  empty *Default*  |

```
## Known Issues

- Shutdown via Post Session Command not yet supported.
- Increased writeable cache partition size (by default). First boot with 12.3.x may take more time (once).
- Display Configurator: Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock can fail.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.

- **Citrix**

	- In regards of CVE-2023-41993, CVE-2023-39928 & CVE-2023-41074: Older Webkit libraries are used in Citrix for compatibility reasons. Further details via Knowledge Base [https://kb.igel.com/securitysafety/en/isn-2023-25-webkit-vulnerabilities-101066782.html]

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **Audio**

	- LG 34CN650 Headset mic via jack is not working
	- LG 27CN650 Headset mic via jack is not working

- **Hardware**

	- Wake up from suspend via UMS does not work on HP mt645 devices. Workaround: Disable system suspend and use shutdown instead.
	- If using 6 x 4K@60Hz monitors on a t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration)
	- The solution:
	-* Open BIOS and increase the VRAM size of the iGPU to 2048MiB (maybe 1024MiB may also work)
	-* Activation of IGEL registry key *x.drivers.swap_card0_with_card1,* so the iGPU will become the Primary GPU. Connector names will be changed with that!!
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645.
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **IGEL Desktop**

	- Globally configured WiFi static IP is not used if establishing WiFi connection via WiFi system tray
	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- Closing shutdown dialog requires a double ESC key press.
	- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
	- On-screen keyboard sporadically crashes when typing.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```
-----

## 2024-02-06 - [12.3.1](readme12.3.1.txt)

```
The new BUILD 12.3.1 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.3.0

## New Features

- Added (enhanced) settings for kernel cmdline options
- New registry keys:
```

| Parameter | Registry | Type | Value | Range |
| ------ | ------ | ------ | ------ | ------ |
| Set reboot kernel parameters. | system.kernel.bootparams.reboot |  | _Default_ | [Default][Bios][Triple][Kbd][Acpi][Efi][Pci] |
| Disable use of initial boot framebuffer. | system.kernel.bootparams.vga_off | bool | enabled / _disabled_ (default) |  |
| Set maximum allowed processor cstate. | system.kernel.bootparams.max_proc_cstate |  | _No limit_ | [No limit][1][2][3][4][5][6][7][8][9] |
| Enable debug output for i8042 driver. | system.kernel.bootparams.i8042.debug | bool | enabled / _disabled_ (default) |  |
| Do not use muxing for i8042 driver. | system.kernel.bootparams.i8042.nomux | bool | enabled / _disabled_ (default) |  |
| Disable use of PnP configuration for i8042 driver. | system.kernel.bootparams.i8042.nopnp | bool | enabled / _disabled_ (default) |  |
| Disable use of AUX loopback command for i8042 driver. | system.kernel.bootparams.i8042.noloop | bool | enabled / _disabled_ (default) |  |
| Ignore timeout signaled by controller for i8042 driver. | system.kernel.bootparams.i8042.notimeout | bool | enabled / _disabled_ (default) |  |
| Reset controller during init for i8042 driver. | system.kernel.bootparams.i8042.reset | bool | enabled / _disabled_ (default) |  |
| Set ACPI kernel parameters. | system.kernel.bootparams.acpi |  | _No setting_ | [No setting][Force][On][Off][Noirq][Strict][Rsdt][Copy_dsdt] |

```

- Changed registry keys:
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| Various PCI subsystem options | system.kernel.bootparams.pci | [Default][Conf Mechanism 1][Conf Mechanism 2][Disable multiple PCI domains][Disable use of MMCONFIG][Disable MSI][Ignore ACPI PCI host bridge window][Ignore ACPI IRQ routing][Route IRQ for all PCI devices] | _Default_ |
| Set maximum allowed cstate on intel cpus. | system.kernel.bootparams.max_cstate | [No limit][0][1][2][3][4][5][6] | _No limit_ |

```

- **Network**

	- Added Quectel EM05-G support for Lenovo ThinkPad L13 AMD Gen4 and L13 Intel Gen4.
	- Added regional support with Quectel EM05-G for US SIM cards on supported Lenovo ThinkPad devices.

- **Hardware**

	- Added hardware support for Lenovo ThinkPad L13 AMD Gen4.
	- Added hardware support for Lenovo ThinkPad L13 Intel Gen4.

## Security Fixes

- For security reasons the accessory 'Network Tools' is enforced to run with Administrator (root) privileges only. Therefore, parameter 'Password protection on page Accessories>Network Tools was removed.
- Fixed libssh2 security issue CVE-2023-48795.
- Fixed openssh security issues CVE-2023-51385, CVE-2023-51384 and CVE-2023-48795.
- Fixed vim-tiny security issues CVE-2022-1725, CVE-2022-1771, CVE-2022-1897, CVE-2022-2000, CVE-2023-46246, CVE-2023-48231, CVE-2023-48233, CVE-2023-48234, CVE-2023-48235, CVE-2023-48236 and CVE-2023-48237
- Fixed glibc security issues CVE-2023-4813 and CVE-2023-4806.
- Fixed nghttp2 security issue CVE-2023-44487.
- Fixed perl security issue CVE-2023-47038.
- Fixed poppler security issues CVE-2022-38349, CVE-2022-37052, CVE-2022-37051, CVE-2022-37050 and CVE-2020-23804.
- Fixed python3.8 security issue CVE-2023-40217.
- Fixed python-cryptography security issue CVE-2023-23931.
- Fixed sqlite3 security issue CVE-2023-7104.
- Fixed tiff security issues CVE-2023-3576 and CVE-2022-40090.
- Fixed tar security issue CVE-2023-39804.
- Updated Bluez to version 5.71-1 to fix CVE-2023-45866.
- Fixed webkit2gtk issues CVE-2023-42916, CVE-2023-42917, CVE-2023-42883 and CVE-2023-42890.
- **X server**
	- Fixed xorg-server security issues CVE-2023-6478 and CVE-2023-6377.

## Resolved Issues

- Fixed: Certain bluetooth devices with Mediatek-based devices were not functional.

- **WiFi**

	- Added registry key to switch between 8852be and rtw_8852be WiFi driver. Switching to 8852be driver possibly fixes some WiFi issues. (Auto uses 8852be on HP mt645 G7).
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| Use 8852be driver instead of rtw_8852be for WLAN. | network.drivers.realtek.use_8852be | [Auto][Yes][No] | _Auto_ |

```

- **Audio**

	- Added parameter to disable timer scheduling in pulseaudio module-udev-detect.
```

| Parameter | Registry | Range | Value |
| ------ | ------ | ------ | ------ |
| Disable timer scheduling for module-udev | multimedia.pulseaudio.daemon.disable-module-udev-tsched | [auto][true][false] | *auto* |

```

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Display Configurator: Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock can fail.
- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
- Increased writeable cache partition size (by default). First boot with 12.3.x may take more time (once).

- **Citrix**

	- In regards of CVE-2023-41993, CVE-2023-39928 & CVE-2023-41074: Older Webkit libraries are used in Citrix for compatibility reasons. Further details via Knowledge Base [https://kb.igel.com/securitysafety/en/isn-2023-25-webkit-vulnerabilities-101066782.html]

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **Audio**

	- LG 34CN650 Headset mic via jack is not working
	- LG 27CN650 Headset mic via jack is not working

- **Hardware**

	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645.
	- If using 6 x 4K@60Hz monitors on a t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration)
	- The solution:
	-* Open BIOS and increase the VRAM size of the iGPU to 2048MiB (maybe 1024MiB may also work)
	-* Activation of IGEL registry key *x.drivers.swap_card0_with_card1,* so the iGPU will become the Primary GPU. Connector names will be changed with that!!
	- Wake up from suspend via UMS does not work on HP mt645 devices. Workaround: Disable system suspend and use shutdown instead.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
	- Closing shutdown dialog requires a double ESC key press.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
	- Globally configured WiFi static ip is not used when establishing a WiFi connection via WiFi system tray

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

```

-----

## 2023-12-19 - [12.3.0](readme12.3.0.txt)

```
The new BUILD 12.3.0 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.2.0

## New Features

- Added system-tray app for mouse and touchpad device configuration.
	- User is able to adjust main mouse and touchpad settings like:
	- Speed
	- Left handed mode
	- Scrolling direction and method
	- Tap to click and palm detection
- Changed default input driver to libinput.
- Added parameter to enable/disable tray-icon and to enable/disable natural scrolling for mice:
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| Natural Scroll | `userinterface.mouse.naturalscroll` | bool | enabled / *disabled* (default) |
| Show input settings tray icon on desktop | `userinterface.system_tray.input.desktop` | bool | *enabled* (default) / disabled |

```
- Added: In Setup Assistant, user can enter optional structure tag during connection to UMS via one-time-password.
- Added: If system gets automatically assigned to an UMS during firstboot, the Setup Assistant presents profile- and app-installation(s) and reboots automatically.
- Added SSO support for Identity Providers using OpenID Connect. Configuration at IGEL Setup > Security > Logon > Single Sign-On > Identity Providers - select Identity Provider "OpenID Connect":
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Client secret` | `auth.cloudidp.oidc.client_secret` | string | empty *Default* |
| `Issuer URL` | `auth.cloudidp.oidc.idpurl` | string | empty *Default* |
| `Client ID` | `auth.cloudidp.oidc.client_id` | string | empty *Default* |

```
- Added SSO support for VMware Workspace ONE Access as Identity Provider. Configuration at IGEL Setup > Security > Logon > Single Sign-On > Identity Providers - select Identity Provider "VMware Workspace ONE Access":
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Client secret`  |  `auth.cloudidp.vmwaccess.client_secret`  |  string  |  empty *Default*  |
|  `Workspace ONE Access issuer URL`  |  `auth.cloudidp.vmwaccess.idpurl`  |  string  |  empty *Default*  |
|  `Client ID`  |  `auth.cloudidp.vmwaccess.client_id`  |  string  |  empty *Default*  |

```
- Added SSO support for Ping Identity / PingOne as Identity Provider. Configuration at IGEL Setup > Security > Logon > Single Sign-On > Identity Providers - select Identity Provider "Ping Identity | PingOne":
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Client secret` | `auth.cloudidp.pingone.client_secret` | string | empty *Default* |
| `PingOne issuer URL` | `auth.cloudidp.pingone.idpurl` | string | empty *Default* |
| `Client ID` | `auth.cloudidp.pingone.client_id` | string | empty *Default* |

```
- Added support for post session commands. To configure and use post session commands, corresponding OS12 App must support post session commands as well.
- Changed the initial default devicename and hostname of UD Pockets to UDP<UnitId>. Systems already in use will only be affected after reset to factory defaults.
- Improved add-on license handling: A message is shown if OS12 App requires add-on license which is not present / available via UMS.
- Updated kernel to version 6.1.63.

- **OSC Installer**

	- Added support for custom Unit ID rules. This offers possibility to choose appropriate MAC address of an internal network interface as Unit ID. Please visit the Knowledge Base for further details and how to use this feature.

- **App Management**

	- Added support for automatic update on boot and automatic update on calendar time. The following parameters were introduced for corresponding configuration.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Check for and download updates for non pinned apps on given calendar time, use the crontab syntax to specify the calendar time` | `update.auto_update_calendar` | string | *empty* |
| `Check for and download updates for non pinned apps on boot` | `update.auto_update_on_boot` | bool | *enabled* (default) / disabled |

```
- **Network**

	- Added MACsec (IEEE 802.1AE) support in dynamic CAK mode.
	- Updated Lenovo FCC unlock tool for support of Quectel EM05 chipset - used on several Lenovo devices.

- **Open VPN**

	- Updated cipher configuration of Open VPN -  and added possibility to specify data-ciphers list. By default the default cipher list AES-256-GCM:AES-128-GCM:CHACHA20-POLY1305 is active. Otherwise, custom list can be specified in the Data ciphers parameter. Enter the ciphers separated with ':'. The existing parameter 'Cipher' is outdated and therefore removed.
```

| Setup | Parameter | Registry | Value |
| ------ | ------ | ------ | ------ |
| `Network > VPN > Open VPN > Connection > Options` | `Data ciphers` | `sessions.openvpn%.vpnopts.data_ciphers` | empty *{*}Default{*}* |
| `Network > VPN > Open VPN > Connection > Options` | `Use default data cipher list` | `sessions.openvpn%.vpnopts.use_default_cipher_list` | *on* / off |

```
- **HID**

	- Updated ELO touch driver to version 5.2 for single-touch - and version 4.3 for multi-touch.

- **X11 system**

	- Changed registry default to activate DRI3 as default.
```

|  Parameter  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ |
|  `Use DRI3`  |  `x.drivers.use_dri3`  |  bool  |  *enabled* (default) / disabled  |

```
- **Multimedia**

	- Added libcam-tools to base system.

- **Hardware**

	- Added hardware support for Lenovo ThinkPad L14 and L15 Gen4 AMD/Intel
	- Added hardware support for Lenovo ThinkStation P3 Tiny.
	- Added hardware support for LG 24CR670I AiO.
	- Added hardware support for LG AiO 34CR650.
	- Added hardware support for LG AiO 27CQ650.
	- Removed support for UD7-LX 10 and UD7-LX 11 (devices do not meet minimal hardware requirements for OS12).

- **Remote Management**

	- Added support for custom device attributes.
	- Added device specific command support for OS12 Apps and OS12 Base System.
	- Fixed sporadically failures while retrieving authentication token within of a 'scan-and-register' or automatic registering process.
	- Switched to the IGEL's implementation of the EST, used for onboarding of devices running IGEL OS12.
	- Switched to RSA 4096 key pair instead of EC-521 - this broadens the compatibility with various application firewalls or reverse proxy systems. The existing key pair is automatically changed from EC to RSA during boot after device is removed from the UMS.
	- Fixed handling of CA chains issued by a public PKI - now the CA certificates of the involved public PKI are automatically added to trusted CA bundle during onboarding process.
	- Fixed retrieving of bootstrapping 'zero-trust' CA certificates - this is involved in ICG-style, automatic and 'scan-and-register' onboarding flows. The retrieving of CA certificates could fail if server side must be accessed over reverse proxy.

- **IGEL Desktop**

	- Added: If OS12 runs on UD Pocket, the Setup Assistant shows the unit ID (usb-serial-number) in system information.
	- Added option to configure time zone within calendar tray app. Feature can be disabled by parameter system.time.timezone_in_tray.
	- Changed default value of palmdetection from false to true.
	- The LAN system tray displays if connection is secured via MACsec.

## Security Fixes

- Fixed libwebp security issue CVE-2023-4863 (initial only Chromium related) and CVE-2023-5129.
- Fixed open-vm-tools security issues CVE-2023-20900, CVE-2023-20867, CVE-2023-34059 and CVE-2023-34058.
- Fixed vim security issues CVE-2023-5535, CVE-2023-5441, CVE-2023-5344, CVE-2023-4781, CVE-2023-4752, CVE-2023-4751, CVE-2023-4750, CVE-2023-4735, CVE-2023-4733, CVE-2022-4293, CVE-2022-4292, CVE-2022-3705, CVE-2022-3591, CVE-2022-3520, CVE-2022-3352, CVE-2022-3324, CVE-2022-3256, CVE-2022-3234, CVE-2022-3099, CVE-2022-3037, CVE-2022-3016, CVE-2022-2598, CVE-2022-2289, CVE-2022-2287, CVE-2022-2286, CVE-2022-2285, CVE-2022-2284, CVE-2022-2264, CVE-2022-2257, CVE-2022-2210 and CVE-2022-2208.
- Fixed cups security issues CVE-2023-4504 and CVE-2023-32360.
- Fixed curl security issues CVE-2023-38039, CVE-2023-38546 and CVE-2023-38545.
- Fixed krb5 security issue CVE-2023-36054.
- Fixed gawk security issue CVE-2023-4156.
- Fixed bind9 security issue CVE-2023-3341.
- Fixed cjose security issue CVE-2023-37464.
- Fixed flac security issue CVE-2020-22219.
- Fixed ghostscript security issues CVE-2023-38559, CVE-2020-21890 and CVE-2020-21710.
- Fixed mysql-8.0 security issues CVE-2023-22058, CVE-2023-22057, CVE-2023-22056, CVE-2023-22054, CVE-2023-22053, CVE-2023-22048, CVE-2023-22046, CVE-2023-22038, CVE-2023-22033, CVE-2023-22008, CVE-2023-22005, CVE-2023-22114, CVE-2023-22112, CVE-2023-22103, CVE-2023-22097, CVE-2023-22092,CVE-2023-22084, CVE-2023-22079, CVE-2023-22078, CVE-2023-22070, CVE-2023-22068, CVE-2023-22066, CVE-2023-22064,CVE-2023-22059 and CVE-2023-22032.
- Fixed poppler security issues CVE-2022-27337, CVE-2020-36024 and CVE-2020-36023.
- Fixed librsvg security issue CVE-2023-38633.
- Fixed tiff security issues CVE-2023-38289, CVE-2023-38288, CVE-2023-3618, CVE-2023-3316, CVE-2023-2908, CVE-2023-26966, CVE-2023-26965, CVE-2023-25433 and CVE-2022-48281.
- Fixed qemu security issues CVE-2023-4135, CVE-2023-40360, CVE-2023-3354, CVE-2023-3255, CVE-2023-3180 and CVE-2023-2861.
- Fixed webkit2gtk security issues CVE-2023-41993, CVE-2023-41074, CVE-2023-40451, CVE-2023-39928, CVE-2023-39434 and CVE-2023-35074.
- Fixed llvm-toolchain-15 security issues CVE-2023-29939, CVE-2023-29934, CVE-2023-29933 and CVE-2023-29932.
- Fixed libx11 security issues CVE-2023-43787, CVE-2023-43786 and CVE-2023-43785.
- Fixed ghostscript security issue CVE-2023-43115.
- Fixed samba security issues CVE-2023-42669, CVE-2023-4154 and CVE-2023-4091.
- Fixed tiff security issue CVE-2023-1916.
- Fixed libxpm security issues CVE-2023-43789, CVE-2023-43788, CVE-2023-43787 and CVE-2023-43786.
- Fixed procps security issue CVE-2023-4016.
- Fixed qtbase-opensource-src security issues CVE-2023-38197, CVE-2023-37369, CVE-2023-34410, CVE-2023-33285, CVE-2023-32763, CVE-2023-32762, CVE-2023-24607 and CVE-2022-25255.
- Fixed qtsvg-opensource-src security issues CVE-2023-32573 and CVE-2021-45930.
- Fixed aom security issues CVE-2021-30475, CVE-2021-30474, CVE-2021-30473, CVE-2020-36135, CVE-2020-36133, CVE-2020-36131 and CVE-2020-36130.
- Fixed openssl security issues CVE-2023-3817 and CVE-2023-3446.
- Fixed xorg-server security issues CVE-2023-5574, CVE-2023-5380 and CVE-2023-5367.
- Fixed opensc security issues CVE-2023-4535, CVE-2023-40661 and CVE-2023-40660.
- Fixed python-urllib3 security issues CVE-2023-45803 and CVE-2023-43804.
- Fixed grub2 security issues CVE-2022-3775, CVE-2022-2601 and CVE-2021-3981.
- Fixed openvpn security issues CVE-2023-46850 and CVE-2023-46849.
- Fixed avahi security issues CVE-2023-38473, CVE-2023-38472, CVE-2023-38471, CVE-2023-38470 and CVE-2023-38469.
- Fixed gnutls28 security issue CVE-2023-5981.
- Fixed user permission configuration of editor mousepad.
- Fixed gstreamer and plugin (libav, omx, vaapi) security issues CVE-2023-44446, CVE-2023-44429, CVE-2023-40476, CVE-2023-40475, CVE-2023-40474, ZDI-CAN-21444, ZDI-CAN-21443, CVE-2023-37329, CVE-2023-37328, CVE-2023-37327
- Fixed libminizip1 security issue CVE-2023-45853

## Resolved Issues

- Fixed known limitation: On some devices the cpu governor did not switch to set value when power supply is plugged or unplugged.
- Added former Single Sign-On configuration parameters for backwards compatibility. These were used before 12.2.0.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Azure AD Tenant Name/ID (deprecated)` | `auth.cloudidp.aad_tenant` | string | empty *Default* |
| `Identity Provider URL (deprecated)` | `auth.cloudidp.idpurl` | string | empty *Default* |
| `Client/Application ID (deprecated)` | `auth.cloudidp.client_id` | string | empty *Default* |
| `Client secret (deprecated)` | `auth.cloudidp.client_secret` | string | empty *Default* |

```
- Fixed immediate wakeup issue after shutdown on some HP mt645 G7.
- Fixed not starting Lenovo docking station TBT 3
- Fixed handling of proxy configurations with a protocol like "http://". If no protocol is specified, system adds "http://". Otherwise, specified protocol is used.
- The Setup Assistant shows base system version in correct scheme / format.
- Fixed label and tooltip of parameter "Deny shadowing via external VNC tool" on page System>Remote Access>Shadow. Before this fix the meaning was the opposite, which was wrong.
- Fixed IGEL OS version showed in System Information accessory.
- Fixed hiding 'About' button in start menu - if set via setup parameter.
- Fixed device getting stuck while reboot/shutdown/logoff if network is offline and local user login is active.

- **App Management**

	- Fixed: Show all app-related errors as notification locally on IGEL OS. Only errors while downloading were shown locally before - now also installation errors are included / shown.

- **Chromium**

	- Fixed Chromium not being able to import certificates with spaces in file name.

- **Network**

	- Added information about used encryption or security type to the ethernet and wifi network tray-apps.
	- Fixed: If WiFi automatic switch is enabled and WiFi got disabled due to an active LAN connection, the user cannot (re-)enable WiFi via system tray app.

- **HID**

	- Fixed handling of ELO touch devices in multi-monitor configuration.
	- Fixed Elo Singletouch (USB) configuration to work after reboot.
	- Fixed touchscreen configuration for devices using standard mouse interface.

- **CUPS Printing**

	- Fixed handling of cups services in base_system. Added conditions to start services only, if cups_printing app is installed.

- **Audio**

	- Fixed configuration of "PCM Volume" at IGEL Setup > Devices > Audio > Options to work for values 100% - 150% (registry key 'userinterfacte.sound.remote_values'). This over amplification must be enabled by parameter 'userinterface.sound.overamplification'.
	- Fixed headset support on LG 24CN650 with sound chip ALC256.
	- Fixed audio on HP t240: Removed internal speaker and microphone devices as not supported. Fixed hotplug of external headsets.

- **Hardware**

	- Fixed function key F8 for microphone on/off on HP mt645 G7.

- **Remote Management**

	- Fixed applying of received settings during boot. Applying could sporadically block and result in a deadlock, the received settings were not applied then.

- **IGEL Desktop**

	- Fixed: Mobile broadband configuration dialogue in IGEL OS Setup Assistant and Setup.
	- Fixed missing suspend button text in suspend confirmation dialog when suspend timeout is triggered

- **Licensing**

	- "Migrate Licenses" button in OSC is off and disabled during installation if no previous installed licenses are found
	- Fixed validity of Starter license after reinstalling OS via OS Creator with "Migrate Settings" activated.
	- Fixed custom Unit ID rules.
	- Fixed computation of the Unit ID. Now wired interfaces take precedence over wireless interfaces again.

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Display Configurator: Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock can fail.
- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
- PXE Image for 12.3.0 is not offered with that release.
- Increased writeable cache partition size (by default). First boot with 12.3.0 may take more time (once).
- **Citrix**
	- In regards of CVE-2023-41993, CVE-2023-39928 & CVE-2023-41074: Older Webkit libraries are used in Citrix for compatibility reasons. Further details via Knowledge Base [https://kb.igel.com/securitysafety/en/isn-2023-25-webkit-vulnerabilities-101066782.html]

- **Chromium**

	- Downgrading base system to earlier versions may result in reset of the Chromium profile partition.

- **Network**

	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **Audio**

	- LG 34CN650 Headset mic via jack is not working
	- LG 27CN650 Headset mic via jack is not working

- **Hardware**

	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645.
	- If using 6 x 4K@60Hz monitors on a t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration)
	- The solution:
	-* Open BIOS and increase the VRAM size of the iGPU to 2048MiB (maybe 1024MiB may also work)
	-* Activation of IGEL registry key *x.drivers.swap_card0_with_card1,* so the iGPU will become the Primary GPU. Connector names will be changed with that!!
	- Wake up from suspend via UMS does not work on HP mt645 devices. Workaround: Disable system suspend and use shutdown instead.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
	- Closing shutdown dialog requires a double ESC key press.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.
	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

-----

## 2023-11-20 - [12.2.2](readme12.2.2.txt)

```
The new BUILD 12.02.2 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.2.1

## New Features

- **OSC Installer**

	- Added support for custom Unit ID rules. This offers possibility to choose appropriate MAC address of an internal network interface as Unit ID. Please visit the Knowledge Base for further details and how to use this feature.

- **HID**

	- Updated ELO touch driver to version 5.2 for single-touch - and version 4.3 for multi-touch.
	- Added support for usage of more than one touchscreen (without calibration for now).
- **Hardware**

	- Validated 256GB 2230 PCIe NVMe module for HP t550 and t655.
	- Validated 256GB 2280 PCIe NVMe module for HP t550 and t655.
	- Validated 512GB 2280 PCIe NVMe module for HP t550 and t655.

## Security Fixes

- Fixed open-vm-tools security issues CVE-2023-34059 and CVE-2023-34058.
- Fixed vim security issues CVE-2023-5535, CVE-2023-5441, CVE-2023-5344, CVE-2023-4781, CVE-2023-4752, CVE-2023-4751, CVE-2023-4750, CVE-2023-4735, CVE-2023-4733, CVE-2022-4293, CVE-2022-4292, CVE-2022-3705, CVE-2022-3591, CVE-2022-3520, CVE-2022-3352, CVE-2022-3324, CVE-2022-3256 and CVE-2022-3234.
- Fixed procps security issue CVE-2023-4016.
- Fixed llvm-toolchain-15 security issues CVE-2023-29939, CVE-2023-29934, CVE-2023-29933 and CVE-2023-29932.
- Fixed aom security issues CVE-2021-30475, CVE-2021-30474, CVE-2021-30473, CVE-2020-36135, CVE-2020-36133, CVE-2020-36131 and CVE-2020-36130.
- Fixed mysql-8.0 security issues CVE-2023-22114, CVE-2023-22112, CVE-2023-22103, CVE-2023-22097, CVE-2023-22092, CVE-2023-22084, CVE-2023-22079,
- Fixed samba security issues CVE-2023-42669, CVE-2023-4154 and CVE-2023-4091.
- Fixed openssl security issues CVE-2023-3817 and CVE-2023-3446.
- Fixed tiff security issue CVE-2023-1916.
- Fixed opensc security issues CVE-2023-4535, CVE-2023-40661 and CVE-2023-40660.
- Fixed python-urllib3 security issues CVE-2023-45803 and CVE-2023-43804.
- **X server**
	- Fixed X.Org-server security issues CVE-2023-5574, CVE-2023-5380 and CVE-2023-5367.

## Resolved Issues

- Fixed IGEL OS version showed in System Information accessory.

- **Chromium**

	- Fixed Chromium not being able to import certificates with spaces in file name.

- **HID**

	- Fixed handling of ELO touch devices in multi-monitor configuration.

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- If assigned app is not available in App Portal, there is no error notification on IGEL OS desktop.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Display Configurator: Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock can fail.
- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
- If different power plans are configured for battery and ac mode, change is not triggered to configured plan once power supply get plugged or unplugged. So far, this issue is known for following device:
	- Lenovo K14 Gen1 (AMD)

- **Citrix**

	- In regards of CVE-2023-41993, CVE-2023-39928 & CVE-2023-41074: Older Webkit libraries are used in Citrix for compatibility reasons.
	- More details in a Knowledge Base via [https://kb.igel.com/securitysafety/en/isn-2023-25-webkit-vulnerabilities-101066782.html]

- **Network**

	- The enumeration of ethernet-interfaces does not match between Setup and the system-tray.
	- In some cases, network is not working in combination of Lenovo K14 Gen1 (AMD) and Lenovo Universal Dock. There is a kernel bugreport open but no proper fix so far.

- **Audio**

	- LG 34CN650 Headset mic via jack is not working
	- LG 27CN650 Headset mic via jack is not working

- **Hardware**

	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645.
	- If using 6 x 4K@60Hz monitors on a t755/t740 with the additional graphic card, one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary, which only has 512MB VRAM (the VRAM is not sufficient in this configuration)
	- The solution:
	-* Open BIOS and increase the VRAM size of the iGPU to 2048MiB (maybe 1024MiB may also work)
	-* Activation of IGEL registry key *x.drivers.swap_card0_with_card1,* so the iGPU will become the Primary GPU. Connector names will be changed with that!!
	- Wake up from suspend via UMS does not work on HP mt645 devices. Workaround: Disable system suspend and use shutdown instead.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
	- Closing shutdown dialog requires a double ESC key press.
	- If two monitors are configured in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, saving leads to a wrong layout order.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.

- **igel-system-tray**

	- Some touchpads are recognized as touchpad and mouse. This results in showing possible user settings for both variants.
```

-----

## 2023-10-31 - [12.2.1](readme12.2.1.txt)

```
The new BUILD 12.02.1 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.2.0

## New Features

- **Hardware**

	- Validated support for LG USB-C Universal Docking.
	- Validated hardware support for Poly Blackwire 5220 and Poly EncorePro 320 USB Headsets.
	- Added hardware support for Lenovo ThinkPad L14 and L15 Gen4 AMD/Intel
	- Added hardware support for Lenovo ThinkStation P3 Tiny.
	- Added hardware support for LG 24CR670I AiO.

- **Modern Desktop**

	- It is now possible to configure the time zone in the calendar tray app. The new feature can be disabled by parameter system.time.timezone_in_tray.

## Security Fixes

- Fixed libwebp security issue CVE-2023-4863 (initial only Chromium related) and CVE-2023-5129.
- Fixed open-vm-tools security issues CVE-2023-20900 and CVE-2023-20867.
- Fixed vim security issues CVE-2022-3099, CVE-2022-3037, CVE-2022-3016, CVE-2022-2598, CVE-2022-2289, CVE-2022-2287, CVE-2022-2286, CVE-2022-2285, CVE-2022-2284, CVE-2022-2264, CVE-2022-2257, CVE-2022-2210 and CVE-2022-2208.
- Fixed gawk security issue CVE-2023-4156.
- Fixed bind9 security issue CVE-2023-3341.
- Fixed cjose security issue CVE-2023-37464.
- Fixed flac security issue CVE-2020-22219.
- Fixed ghostscript security issues CVE-2023-38559, CVE-2020-21890 and CVE-2020-21710.
- Fixed mysql-8.0 security issues CVE-2023-22058, CVE-2023-22057, CVE-2023-22056, CVE-2023-22054, CVE-2023-22053, CVE-2023-22048, CVE-2023-22046, CVE-2023-22038, CVE-2023-22033, CVE-2023-22008 and CVE-2023-22005.
- Fixed poppler security issues CVE-2022-27337, CVE-2020-36024 and CVE-2020-36023.
- Fixed librsvg security issue CVE-2023-38633.
- Fixed tiff security issues CVE-2023-38289, CVE-2023-38288, CVE-2023-3618, CVE-2023-3316, CVE-2023-2908, CVE-2023-26966, CVE-2023-26965, CVE-2023-25433 and CVE-2022-48281.
- Fixed cups security issues CVE-2023-4504 and CVE-2023-32360.
- Fixed curl security issue CVE-2023-38039.
- Fixed krb5 security issue CVE-2023-36054.
- Fixed qemu security issues CVE-2023-4135, CVE-2023-40360, CVE-2023-3354, CVE-2023-3255, CVE-2023-3180 and CVE-2023-2861.
- Fixed libvpx security issues CVE-2023-5217 and CVE-2023-44488.
- Fixed libx11 security issues CVE-2023-43787, CVE-2023-43786 and CVE-2023-43785.
- Fixed libxpm security issues CVE-2023-43789, CVE-2023-43788, CVE-2023-43787 and CVE-2023-43786.
- Fixed webkit2gtk security issues CVE-2023-41993, CVE-2023-41074, CVE-2023-40451, CVE-2023-39928, CVE-2023-39434 and CVE-2023-35074.
- Fixed curl security issues CVE-2023-38546 and CVE-2023-38545.
- Fixed ghostscript security issue CVE-2023-43115.

## Resolved Issues

- Fixed screen lagging issue with Dell Latitude 7430
- Added possibility to configure Intel PSR setting over IGEL registry
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Change settings for intel PSR (panel self refresh).`  |  `x.drivers.intel.psr`  |  [Default][Disable][Enable][Use only up to PSR1][Use up to PSR2]  |  *Default*  |

```
- Added old Single Sign-On configuration parameters for backward compatibility.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Azure AD Tenant Name/ID (deprecated)` | `auth.cloudidp.aad_tenant` | string | empty *Default* |
| `Identity Provider URL (deprecated)` | `auth.cloudidp.idpurl` | string | empty *Default* |
| `Client/Application ID (deprecated)` | `auth.cloudidp.client_id` | string | empty *Default* |
| `Client secret (deprecated)` | `auth.cloudidp.client_secret` | string | empty *Default* |

```
- Fixed immediate wakeup issue after shutdown on some HP mt645 G7.
- Fix handling of proxy configurations with a protocol like "http://". If no protocol is specified the system will add "http://" otherwise the specified protocol will be used.
- The Setup Assistant now shows the base system version in the new scheme/format.
- Fixed label and tooltip of parameter "Deny shadowing via external VNC tool" on page System>Remote Access>Shadow. Before this fix the meaning was the opposite, which was wrong.

- **App Management**

	- Show all app installation errors as notification locally on the IGEL OS, before only errors during downloading were shown locally

- **Hardware**

	- Fixed function key F8 for microphone on/off on HP mt645 G7.


- **Remote Management**

	- Fixed applying of received settings during boot, the applying could sporadically block in a dead-lock and the received settings will be not applied then.

- **IGEL Desktop**

	- Mobile broadband configuration dialogue in IGEL OS Setup-Assistant and Config-Dialog was updated.
	- Fixed missing suspend button text in suspend confirmation dialog when suspend timeout is triggered

- **igel-system-tray**

	- If the Wi-Fi automatic switch is enabled and Wi-Fi got disabled because of an active LAN connection, the user is no longer allowed to manually turn Wi-Fi on in the wifi-system-tray.

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- If assigned app is not available in App Portal, there is no error notification on IGEL OS desktop.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- Display Configurator: Rotation of displays connected to the Lenovo ThinkPad USB-C Hybrid Dock can fail.
- Display configuration of displays connected to HP G5 Docking Station may fail on HP t655.
- If different power plans are configured for battery and ac mode, they will not automatically change to the configured power plan when the power supply get plugged in or unplugged. So far this issue is known for the following devices:
	- Lenovo K14 Gen1 (AMD)

- **Citrix**

	- Regarding CVE-2023-41993, CVE-2023-39928 & CVE-2023-41074: For compatibility with Citrix, older Webkit libraries are used instead of the latest ones to continue working properly.
	- More information: [https://kb.igel.com/securitysafety/en/isn-2023-25-webkit-vulnerabilities-101066782.html]

- **Network**

	- The enumeration of ethernet-interfaces is not matching between the Setup and the system-tray.
	- In some cases the network is not working with the combination of the Lenovo K14 Gen1 (AMD) and the Lenovo Universal Dock. There is a kernel bugreport open which no proper fix up to now.

- **Audio**

	- LG 34CN650 Headset mic via jack is not working
	- LG 27CN650 Headset mic via jack is not working

- **Hardware**

	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
	- Built-in fingerprint sensor is not supported on HP mt440 and mt645.
	- If using 6 x 4K@60Hz monitors on a t755/t740 with the additional graphic card one or two of the monitors may stay black after coming back from DPMS off state.
	- This is caused by using the additional graphic card as primary one which only have 512MB VRAM (the VRAM is not enough in this configuration)
	- The solution here is:

	  -* Go to the BIOS and increase the VRAM size of the iGPU to 2048MiB (maybe 1024MiB may also work)
	  -* Activate the IGEL registry key *x.drivers.swap_card0_with_card1* so the iGPU will become the Primary GPU. Please be aware that the connector names will change then.

	- Wake up from suspend via UMS does not work on HP mt645 devices. Workaround: Disable system suspend and use shutdown instead.

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
	- Closing shutdown dialog requires a double ESC key press.
	- When trying to configure two monitors in a vertical layout (one above the other), and those monitors are configured with "auto-detect" resolution, then saving leads to a wrong layout order.

- **Licensing**

	- Manual deployment of add-on licenses for IGEL Agent for Imprivata licenses (via UMS) is only possible after finished installation of IGEL Agent for Imprivata app on device.
```

-----

## 2023-09-12 - [12.2.0](readme12.2.0.txt)

```
The new BUILD 12.02.0 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.01.140

## New Features

- **Hardware**

	- Added hardware support for LG CQ601I-6N.
	- Added hardware support for HP t740.
	- Added hardware support for Lenovo K14 Gen 1 (Intel).
	- Added hardware support for Lenovo ThinkEdge SE10.
	- Added hardware support for Lenovo neo 50q (I3)
	- Added hardware support for HP Pro mt440 G3.
	- Added hardware support for HP mt645 G7.
	- Added hardware support for Lenovo neo 50q (Celeron).
	- Added hardware support for HP Elite t755.
```

-----

## 2023-07-20 - [12.01.140](readme12.01.140.1.txt)

```
The new BUILD 12.01.140 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.01.120 BUILD 1

## New Features

- Added handling of add-on license for IGEL Agent for Imprivata

## Resolved Issues

- Fixed AD passthrough authentication for Citrix sessions.
- Fixed freeze during boot if more than 10 wireless interfaces were created.

- **Hardware**

	- Fixed system suspend on Lenovo K14 Gen1.

- **Remote Management**

	- Fixed: User interactions in UMS-triggered notifications are directly effective now (without timeout).

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- If assigned app is not available in App Portal, there is no error notification on IGEL OS desktop.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- Display Settings setup page:
	- There is no monitor info button available yet.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- SSO with Okta user account does not work as expected if two or more Chromium sessions open the Okta web profile.
- Network related warnings / error messages are shown for authentication of local user (which is not a network-based authentication).
- Network disconnection during SSO requires a manual restart of SSO process via provided 'restart single sign-on' button - after (re-)established network connection.

- **OSC Installer**

	- Deployment of initial settings via OS Creator does not work reliable (yet).

- **Open VPN**

	- VMware Horizon Teams Optimization is not functional if connected via OpenVPN.

- **Imprivata**

	- After installation of IGEL Agent for Imprivata, an additional / second reboot is necessary to get the feature licensed and functional.

- **Audio**

	- Lenovo K14 Gen1 internal microphone is not working.
	- LG 34CN650 Headset mic via jack is not working
	- LG 27CN650 Headset mic via jack is not working

- **Hardware**

	- System suspend is not supported on
		- LG 24CN650
		- LG 27CN650
		- LG 34CN650
		- IGEL UD7-LX11 (H850C)
	- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1

- **IGEL Desktop**

	- On-screen keyboard sporadically crashes when typing.
	- On-screen keyboard is not supported in Setup Assistant yet.
	- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.

- **Licensing**

	- UD Pocket Starter License is not deployed at first boot.
	- Manual deployment of IGEL Agent for Imprivata licenses to devices in UMS is only possible after the installation of the IGEL Agent for Imprivata app on the device has finished.
```

-----

## 2023-06-12 - [12.01.120](readme12.01.120.1.txt)

```
The new BUILD 12.01.120 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.01.110 BUILD 1

## New Features

## Security Fixes

- Fixed heimdal security issue CVE-2022-45142.
- Fixed samba security issues CVE-2023-0922, CVE-2023-0614, CVE-2022-45141, CVE-2022-44640, CVE-2022-42898, CVE-2022-38023, CVE-2022-37967, CVE-2022-37966, CVE-2022-3796 and CVE-2022-3437.
- Fixed net-snmp security issues CVE-2022-44793, CVE-2022-44792 and CVE-2022-4479.
- Fixed openssl security issues CVE-2023-0466, CVE-2023-0465, CVE-2023-0464, CVE-2023-0286, CVE-2023-0215, CVE-2022-4450 and CVE-2022-4304.
- Fixed tar security issue CVE-2022-48303.
- Fixed curl security issues CVE-2023-27538, CVE-2023-27537, CVE-2023-27536, CVE-2023-27535, CVE-2023-27534 and CVE-2023-27533.
- Fixed ghostscript security issue CVE-2023-28879.
- Fixed cups-filters security issue CVE-2023-24805.

## Resolved Issues

- Fixed notification for session autostart
- Fixed: SSO with Okta in Chromium functional over browser restarts.
- Fixed autostart notifications for apps.
- Fixed system suspend on HP MT645
- Fixed system suspend on Lenovo K14 Gen1
- **Network**
	- Fixed tray icon for Fibocom L860-GL-16 LTE Module
- **Remote Management**
	- Fixed configuration of additional WiFi networks (if configured via UMS).

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- System suspend is not supported on
	- LG 24CN650
	- LG 27CN650
	- LG 34CN650
	- IGEL UD7-LX11 (H850C)
- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
- Lenovo K14 Gen1 internal microphone is not working.
- LG 34CN650 Headset mic via jack is not working
- LG 27CN650 Headset mic via jack is not working
- If assigned app is not available in App Portal, there is no error notification on IGEL OS desktop.
- On-screen keyboard sporadically crashes when typing.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- Display Settings setup page:
	- There is no monitor info button available yet.
- UD Pocket Starter License is not deployed at first boot.
- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.
- SSO with Okta user account does not work as expected if two or more Chromium sessions open the Okta web profile.
- Network related warnings / error messages are shown for authentication of local user (which is not a network-based authentication).
- Network disconnection during SSO, needs a manual restart of SSO process using provided restart single sign-on button, after network connection.
- SSO configuration fields keep their value after changing of Identity Provider.

- **Open VPN**
	- VMware Horizon Teams Optimization is not functional if connected via OpenVPN.

- **Imprivata**
	- After installation of the IGEL Imprivata Agent there is an additional second reboot necessary to get the feature licensed and functional.

- **Igel Desktop**
	- On-screen keyboard is not supported in Setup Assistant yet.
```

-----

## 2023-04-17 - [12.01.110](readme12.01.110.1.txt)

```
The new BUILD 12.01.110 for IGEL Workspace is ready.

These are the release notes published with that release:

# Changes since: 12.01.100 BUILD 1

# New Features

- Updated EULA to version of April 2023

## Resolved Issues

- **Hardware**

	- Fixed hardware detection of LG CQ600I-6N device.

## New Features

- Added SSO login for Azure AD IdP using web context.

- Added setup parameter, required to set if Okta is selected as IdP.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Client secret` | `auth.cloudidp.client_secret` | string | empty *Default* |

```
- Introduced new setup parameter, required to be set if Azure AD is selected as IdP.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Azure AD Tenant Name/ID` | `auth.cloudidp.aad_tenant` | string | empty *Default* |

```
- Added IGEL Add-On License support.

- Changed touchpad parameter name from `Enable Touchpad` to `Enable Touchpad on Boot` which make it more obvious what is meant here.
```

|  Setup  |  Parameter  |  Tooltip  |  Registry   |  Type       |  Value      |
| ------ | ------ | ------ | ------ | ------ | ------ |
|  `User Interface > Input > Touchpad`  |  `Enable Touchpad on Boot`  |  `Can be overruled by Hotkey.`  |  `userinterface.touchpad.general.TouchpadEnable`  |  bool  |  *enabled* (default) / disabled  |

```
- Also changed function of TouchpadOff registry key to only be used to switch on and off the tapping.
```

|  Setup  |  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ | ------ |
|  `User Interface > Input > Touchpad`  |  `Tapping Mode`  |  `userinterface.touchpad.general.TouchpadOff`  |  [With tapping][Without tapping]  |  *With tapping*  |

```
- Added new registry key to set left-hand on touchpad devices
```

|  Parameter  |  Registry  |  Type  |  Value  |
| ------ | ------ | ------ | ------ |
|  `Left hand`  |  `userinterface.touchpad.general.LeftHand`  |  bool  |  *disabled* (default)/enabled |

```
- Added WiFi Regulatory Domain configuration to Setup Assistant.

- Added setup parameter to enable/disable debugging mode of SSO related services and programs.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Enable Debugging of Single Sign-On` | `debug.auth.cloudidp_debug` | bool | enabled / *disabled* (default) |

```
- Added registry key to enable natural scrolling
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Natural Scroll` | `userinterface.touchpad.general.naturalscroll` | bool | *disabled* (default)/enabled |

```
- Added parameter to adjust position of shadow indicator popup window.
```

| IGEL Setup | Parameter | Registry | Range |
| ------ | ------ | ------ | ------ |
| System > Remote Access > Shadow | `Position of the indicator` | `userinterface.vncserver.indicatorposition` | [Bottom left][ *Bottom right* ][Top left][Top right] |

```
- Added setup option to disable Single-Sign-On URL restrictions for debugging purposes.
```

| Parameter | Registry | Type | Value |
| ------ | ------ | ------ | ------ |
| `Disable Single Sign-On URL Restrictions` | `debug.auth.cloudidp_disable_url_restrictions` | bool | enabled / *disabled* (default) |

```
- Updated EULA to version of April 2023

- **App Management**

	- Added: Automatic up- / downgrade is not allowed for pinned apps (assigned via UMS). Base System version is always pinned - even if not assigned via UMS.

- **X11 system**

	- Fixed default mirror mode from Panning to Scale down
```

|  Parameter  |  Registry   |  Range      |  Value      |
| ------ | ------ | ------ | ------ |
|  `Choose the mode which should be used for mirroring monitors if resolution differs.`  |  `x.xserver%.mirror_mode`  |  [Panning][Biggest common resolution][Scaling][Scaling down]  |  *Scaling down*  |

```
## Security Fixes

- Fixed nss security issue CVE-2023-0767.
- Fixed pam security issue CVE-2022-28321.
- Fixed webkit2gtk security issues CVE-2023-23529, CVE-2023-23518, CVE-2023-23517 and CVE-2022-42826.
- Fixed openssl security issues CVE-2023-0286, CVE-2023-0215, CVE-2022-4450 and CVE-2022-4304.
- Fixed libarchive security issues CVE-2022-36227 and CVE-2022-28066.
- Fixed tiff security issues CVE-2023-0804, CVE-2023-0803, CVE-2023-0802, CVE-2023-0801, CVE-2023-0800, CVE-2023-0799, CVE-2023-0798, CVE-2023-0797, CVE-2023-0796 and CVE-2023-0795.
- Fixed rsync security issue CVE-2022-29154.
- Fixed tpm2-tss security issue CVE-2023-22745.
- Fixed curl security issues CVE-2023-23916, CVE-2023-23915, CVE-2023-23914, CVE-2022-43552 and CVE-2022-43551.
- Updated ca-certificates to version 20230311.

## Resolved Issues

- Fixed screensaver customization.
- Fixed multi monitor configuration failures in setup.
- Check hash and signature of osc partition in pxe initrd

- **App Management**
	- Improve error handling when resolving app dependencies, send errors to UMS
	- Add app installation status 'limited functionality' which is used for example when a basesys partition mount fails due to a missing license.
	- Fixed typo in app status "unusable"

- **Firmware Update**
	- Fixed handling of wrong passwords in the PIN query dialog when updating the base system with TPM PCR+PIN enabled in the Device Encryption.

- **Audio**
	- Fixed LG AIO 24CN650 TRRS headset output.
	- Fixed LG 34CN650 AiO DP/HDMI audio output.

- **Hardware**
	- Fixed hardware detection of LG CQ600I-6N device.

- **Remote Management**
	- Fixed connection to a UMS connector if the server uses a TLS certificate containing only its FQDN hostname.

- **Igel Desktop**
	- Fixed sporadic mobile broadband initialization failures in Setup Assistant.

- **igel-notify-ui**
	- Fixed monitor placement of tray app dialogs if multiple monitors are used.

- **igel-system-tray**
	- Improved CPU power plan regulation in battery status tray app.

## Known Issues

- Display Configurator may show hotplugged monitors as disabled.
- Issues may occur if monitors are connected via docking station.
	- In general: Monitor hotplug not stable yet and can trigger misconfiguration.
- System suspend is not supported on
	- Lenovo K14 Gen1
	- HP MT645
	- LG 24CN650
	- LG 27CN650
	- LG 34CN650
	- IGEL UD7-LX11 (H850C)
- Wake on LAN is not functional on Dell OptiPlex 3000 and Lenovo K14 Gen1
- Lenovo K14 Gen1 internal microphone is not working.
- LG 34CN650 Headset mic via jack is not working
- LG 27CN650 Headset mic via jack is not working
- If assigned app is not available in App Portal, there is no error notification on IGEL OS desktop.
- The On-screen keyboard sporadically crashes when typing.
- The downgrade to base system 12.00.900 or 12.00.910 is not supported.
- Display Settings setup page:
	- There is no monitor info button available yet.
- SSO with Okta does not work in Chromium after browser restart.
- UD Pocket Starter License is not deployed at first boot.
- Autostart notification not supported yet.
- XFWM4 composite manager can break screen lock and enables sporadically access to open applications. It is recommended to not enable registry key windowmanager.wm0.variables.usecompositing. The composite manager is disabled by default.
- In very rare cases all apps are lost after an update. Should this be the case, an error message is shown "Opening system App Journal failed." - if the device is manged, the apps will be reinstalled after a reboot.

- **Open VPN**
	- VMware Horizon Teams Optimization is not functional if connected via OpenVPN.

- **Imprivata**
	- After installation of the IGEL Imprivata Agent there is an additional second reboot necessary to get the feature licensed and functional.

- **Igel Desktop**
	- On-Screen keyboard is not supported in Setup Assistant yet.
```

-----