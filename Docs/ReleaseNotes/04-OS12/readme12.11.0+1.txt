IGEL OS Creator  
===============

Firmware version 12.11.0+1  
Release date 2026-12-15  
Last update of this document 2026-12-15  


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


Release Notes of installable IGEL OS 12 base system
================================================================================

# Changes since: 12.11.0

## New Features
- **IGEL Desktop**
	- Added option to group open Horizon windows of the same application under a single taskbar entry.
	- Extended `windowmanager.wm%.variables.tasklist_sort_order` with new value "Combine Horizon applications" on page "User Interface > Desktop > Taskbar Items".
	- Added periodic re-display of disclaimer dialog while the login screen is visible. The user has to acknowledge again before the endpoint can be accessed. The default timeout is 120 seconds.
		| Parameter | Registry | Value |
		| ------ | ------ | ------ |
		| Show disclaimer again on login screen after (in seconds) | userinterface.disclaimer.login_timeout | 120 (default) |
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
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Audiobackend` | `multimedia.audiobackend` | [pipewire][pulseaudio] | *pipewire* |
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
