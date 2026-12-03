IGEL OS Creator  
===============

Firmware version 12.11.0  
Release date 2026-12-03  
Last update of this document 2026-12-03  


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

# Changes since: 12.10.0

## New Features
- Replaced the on-screen keyboard Florence with Onboard in base system.
	- New parameters:
		| Parameter | Registry | Type | Value |
		| ------ | ------ | ------ | ------ |
		| `Hide quit button` | `userinterface.softkeyboard.disable_quit` | bool | false *Default* / true |
		| `Hide on physical key press` | `userinterface.softkeyboard.hide_on_physical_key_press` | bool | false *Default* / true |
		| `Auto-show pause after key press` | `userinterface.softkeyboard.hide_on_physical_key_press_pause` | integer | 0 *Default* |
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
	| Parameter | Registry | Setup Page | Type | Value |
	| ------ | ------ | ------ | ------ | ------ |
	| `Suspend without logging off` | `system.suspend_options.suspend_without_logoff` | System -> Power Options -> System | bool | enabled / disabled (default) |
- Added registry options for configuring the userspace out-of-memory (OOM) killer.
	| Parameter | Registry | Type | Value |
	| ------ | ------ | ------ | ------ |
	| `Processes to exclude from OOM handling (dangerous)` | `system.memory.earlyoom.ignore_processes` | string | empty *Default* |
	| `Available memory threshold for SIGTERM (%)` | `system.memory.earlyoom.mem_term_percent` | integer | 10 *Default* |
	| `Available memory threshold for SIGKILL (%)` | `system.memory.earlyoom.mem_kill_percent` | integer | 5 *Default* |
	| `Free swap threshold for SIGTERM (%)` | `system.memory.earlyoom.swap_term_percent` | integer | 10 *Default* |
	| `Free swap threshold for SIGKILL (%)` | `system.memory.earlyoom.swap_kill_percent` | integer | 5 *Default* |
	| `Process names that earlyoom avoids terminating` | `system.memory.earlyoom.avoid_processes` | string | empty *Default* |
	| `Additional processes to terminate first` | `system.memory.earlyoom.prefer_processes` | string | empty *Default* |
- Added Device Encryption Mode and Device Encryption State to the Hardware section of the About tool.
- Improved TPM-based device encryption support to be more generic, reducing its dependence on the specific device model. Requires TPM 2.0 and enabled Secure Boot.
- **OSC Installer**
	- Added: Boot menu of the OSC image now displays the IGEL OS version that will be installed.
- **UD Pocket**
	- Added support for UD Pocket Licensing (UDL) for devices with serial numbers starting from K086730001, including license expiration warnings.
- **App Management**
	- Added a parameter to disable default repositories. The parameter disables all repositories with a priority of 110 or lower, built-in repositories, and repositories provided by UMS as an update proxy.
		| IGEL Setup | Parameter | Registry | Type | Value |
		| ------ | ------ | ------ | ------ | ------ |
		| System > Update | `Disable default repositories` | `update.disable_default_repos` | bool | enabled / *disabled* (default) |
- **Network**
	- Updated libproxy to version 0.5.9, thus adding support for downloading PAC files via HTTPS
	- Added the following parameter for network bond configuration:
		| Parameter | Registry | Range | Value | Type |
		| ------ | ------ | ------ | ------ | ------ |
		| `Autoconnect retries` | `network.interfaces.bonding.bond%.autoconnect_retries` | [active][backup][all] | -1 *Default* | integer |
		| `Fail-over MAC` | `network.interfaces.bonding.bond%.fail_over_mac` | [none] | *none* |  |
		| `Primary reselect` | `network.interfaces.bonding.bond%.primary_reselect` | [active][follow] | *always* |  |
		| `ARP validate` | `network.interfaces.bonding.bond%.arp_validate` | [always] | *none* |  |
		| `Deliver traffic on inactive slaves` | `network.interfaces.bonding.bond%.all_slaves_active` | [better][failure] | enabled / *disabled* (default) | bool |
		| `Bond options (fallback)` | `network.interfaces.bonding.bond%.bond_options` | [none] | empty *Default* | string |
	- Added kernel support for legacy iptables.
- **WiFi**
	- Added possibility in tray application to connect to unmanaged wireless enterprise networks.
		- New parameters:
			| Parameter | Registry | Value |
			| ------ | ------ | ------ |
			| `Show unmanaged enterprise networks` | `network.interfaces.wirelesslan.device0.show_unmanaged_enterprise_ssids` | false *Default* / true |
			| `Allow saving credentials` | `network.interfaces.wirelesslan.device0.allow_saving_credentials` | never *Default* / permanent |
	- Added thirdparty mediatek mt76 WiFi drivers and added a registry key to use them (not in use on default)
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Prefer thirdparty WLAN mediatek mt76 driver instead of in kernel one.` | `network.drivers.mediatek.prefer_thirdparty_mt76` | [Auto][Yes][No] | *Auto* |
	- Added an option to use in-kernel Realtek rtw89 WiFi drivers instead of the default thirdparty drivers (thirdparty drivers remain the default)
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Prefer thirdparty WLAN rtw89 driver instead of in kernel one.` | `network.drivers.realtek.prefer_thirdparty_rtw89` | [Auto][Yes][No] | *Auto* |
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
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Perform full DP MST re-initialization at resume.` | `x.drivers.intel.dp_mst_teardown_quirk` | [Auto][True][False] | *Auto* |
	- Added support of Blue Line HMI OP215 J6412.
	- Added a parameter to configure the Intel DSP driver for the ClearCube CD7042.
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Force the audio DSP driver. Use "Legacy HD-Audio" when the auto-detected driver fails to create a sound card.` | `system.sound_driver.snd_intel_dspcfg.dsp_driver` | [Default][Legacy HD-Audio][Intel SST][Intel SOF][Intel AVS] | *Default* |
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
		| Parameter | Registry | Type | Value | Tooltip |
		| ------ | ------ | ------ | ------ | ------ |
		| `Unfocus window when leaving window with mouse.` | `windowmanager.wm%.variables.clicktofocus_unfocusonleave` | bool | disabled *Default* / enabled | When turned on, the current window gets unfocused when the mouse cursor leaves the current window. Only used when `windowmanager.wm%.variables.clicktofocus` is set to false. |
	- Added a password visibility toggle for password and PIN fields in the Active Directory/Kerberos and Local User logon and screen lock dialogs. The toggle can be configured using the following parameter:
		| Setup | Parameter | Registry | Value |
		| ------ | ------ | ------ | ------ |
		| Security > Logon > Local User | Show password visibility toggle button | sessions.xlock0.options.show_password_toggle | false(default)/true |
		| Security > Logon > Active Directory/Kerberos |  |  |  |
	- Added a parameter to activate mirror mode for all connected displays.
		| Parameter | Registry | Type | Value | Tooltip |
		| ------ | ------ | ------ | ------ | ------ |
		| `Force mirror mode for all connected displays` | `x.xserver0.mirror_all` | bool | enabled / *disabled* (default) | `When enabled, forces the display layout into mirror mode, equivalent to activating the mirror mode from the tray application` |
	- Added support for showing tray applications via hotkey when not shown in tray panel.
	- Added the parameter `userinterface.system_tray.memory_mode` to control the memory usage of tray applications.
		| Parameter | Registry | Type | Value | Tooltip |
		| ------ | ------ | ------ | ------ | ------ |
		| `Memory Mode` | `userinterface.system_tray.memory_mode` | string | performance *Default* / save memory | In the 'Save Memory' mode the system tray will consume less memory, but opening a system tray window will take slightly longer |
	- Added WEBKIT_DISABLE_DMABUF_RENDERER=1 and WEBKIT_DISABLE_COMPOSITING_MODE=1 to environment for better memory usage and performance
	- Added a parameter to turn on mutter debug output.
		| Parameter | Registry | Type | Value | Tooltip |
		| ------ | ------ | ------ | ------ | ------ |
		| `Enable mutter debug` | `windowmanager.wm0.variables.enable_mutter_debug` | bool | enabled / *disabled* (default) | `Sets the environment variable MUTTER_DEBUG=all` |
- **IMC**
	- Added support for IGEL Managed Container (IMC) app.
- **Mobile Broadband**
	- Added Quectel EM160R-GL Gen2, Quectel EM061K-GL and Quectel RM520N-GL WWAN support for Lenovo T14 Gen 5 series.
	- Added a new setup parameter `network.interfaces.mobile_broadband.lenovo_unlock_impl` that can be used to switch between the two unlock tool implementations.
		|  Parameter  |  Registry   |  Range      |  Value      |
		| ------ | ------ | ------ | ------ |
		|  `Lenovo unlock tool implementation`  |  `network.interfaces.mobile_broadband.lenovo_unlock_impl`  |  [Auto][Private (IGEL-specific, legacy)][Public (Github-based, preferred)]  |  *Auto*  |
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
	| Parameter | Registry | Type | Value | Range |
	| ------ | ------ | ------ | ------ | ------ |
	| `Sidebar Visibility` | `userinterface.fileman.sidebar` | string | *Auto* | [Auto][Off][On] |
	| `Directory to add in the sidebar` | `userinterface.fileman.places%.path` | string | empty *Default* |  |
	| `Directory's icon path` | `userinterface.fileman.places%.icon` | string | empty *Default* |  |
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
		| Parameter | Registry | Type | Value |
		| ------ | ------ | ------ | ------ |
		| `Enable Energy Efficient Ethernet (EEE)` | `network.interfaces.ethernet.device%.enable_eee` | bool | *enabled* (default) / disabled |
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
		| Parameter | Registry | Value |
		| ------ | ------ | ------ |
		| Card drivers | scard.pkcs11.opensc.default.card_drivers | (empty)(default) |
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
		| Parameter | Registry | Type | Value |
		| ------ | ------ | ------ | ------ |
		| `Use generic modesetting driver for AMDGPU in Dual GPU cases.` | `x.drivers.amdgpu.use_modesetting_for_dual_gpu` | bool | *enabled* (default) / disabled |
- **VirtualBox**
	- Fixed a mouse position offset which occurred after adding or removing a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed visual distortions which occurred when adding a 2nd display when using IGEL OS as a virtual machine on a SINA Workstation.
	- Fixed driver selection for the VMGFX DRM driver by adding a registry option to use modesetting, enabled by default on SINA Workstation virtual machines
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Use generic modesetting driver for VMWare virtual graphics.` | `x.drivers.vmware.use_modesetting` | [Auto][True][False] | *Auto* |
- **Audio**
	- Fixed incorrect test sound playback for mono audio output in audio tray app, where "Front Left" was played instead of "Front Center".
	- Fixed incorrect default audio output selection for DisplayPort and HDMI monitors on Amulet Hotkey DX1715 devices.
	- Fixed incomplete or unintended test sound playback when switching between audio output devices in the audio tray app.
	- Fixed audio debug messages appearing during normal operation.
	- Fixed audio volumes not getting reset to profile settings.
- **Hardware**
	- Fixed display resolution limitations on certain monitors by adding an option to ignore the stereo mode flag in the monitor EDID.
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Ignore stereo mode flag in EDID` | `x.drivers.kms.ignore_stereo_mode` | [Default][Enabled][Disabled] | *Default* |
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
		| Parameter | Registry | Range | Value |
		| ------ | ------ | ------ | ------ |
		| `Pad missing method arguments in ACPICA` | `system.acpi_params.pad_missing_method_args` | [Default][True][False] | *Default* |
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
	- Fixed dead keys not producing correctly accented characters in the Start Menu search field when using German and Swiss keyboard layouts. Pressing a dead key followed by a letter, such as ´ + e, now produces the correctly accented character (‚).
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
