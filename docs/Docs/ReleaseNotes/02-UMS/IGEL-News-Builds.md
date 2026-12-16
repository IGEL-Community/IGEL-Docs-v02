# IGEL News: UMS

**NOTE:**

----

## 2026-12-16 - [12.16.100](Readme-12.16.100.txt)

```
=============================================================================
Supported environment:
=============================================================================

# IGEL Universal Management Suite

**Version 12.16.100**  
Release date: 16.12.2026

HTML version of this Readme is available at: <https://kb.igel.com/en/universal-management-suite/current/ums-release-notes>

---

## Supported environment

### UMS Server

- Microsoft Windows Server 2019 (64 bit)
- Microsoft Windows Server 2022 (64 bit)
- Microsoft Windows Server 2025 (64 bit)
- Ubuntu 22.04 (64 bit)
- Ubuntu 24.04 (64 bit)
- Oracle Linux 7 (64 bit)
- Oracle Linux 8 (64 bit)
- Red Hat Enterprise Linux (RHEL) 7 (64 bit)
- Red Hat Enterprise Linux (RHEL) 8 (64 bit)
- Red Hat Enterprise Linux (RHEL) 9 (64 bit)
- Amazon Linux 2
- Amazon Linux 2023

### UMS Client

- Microsoft Windows 10 (64 bit)
- Microsoft Windows 11 (64 bit)
- Microsoft Windows Server 2019 (64 bit)
- Microsoft Windows Server 2022 (64 bit)
- Microsoft Windows Server 2025 (64 bit)
- Ubuntu 22.04 (64 bit)
- Ubuntu 24.04 (64 bit)
- Oracle Linux 7 (64 bit)
- Oracle Linux 8 (64 bit)
- Red Hat Enterprise Linux (RHEL) 7 (64 bit)
- Red Hat Enterprise Linux (RHEL) 8 (64 bit)
- Red Hat Enterprise Linux (RHEL) 9 (64 bit)
- Amazon Linux 2
- Amazon Linux 2023

### Backend database (DBMS)

- Microsoft SQL Server 2017 (with cluster support)
- Microsoft SQL Server 2019 (with cluster support)
- Microsoft SQL Server 2022 (with cluster support)
- Oracle 19c (with cluster support)
- Oracle 21c (with cluster support)
- PostgreSQL 11–18
- Apache Derby 10.9–10.14
- Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
- Azure SQL Managed Instance

> Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.  
> See also: <https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en>

### Browser

- Microsoft Edge 156.0+
- Mozilla Firefox 159.0+
- Google Chrome 156.0+

---

## Known issues and important information

Reverse Proxy Configuration: Due to an Apache Tomcat update, WebSocket upgrades via HTTP/1.0 are no longer supported. Before upgrading UMS, ensure that your reverse proxy uses HTTP/1.1 for WebSocket connections to UMS. Otherwise, device connectivity may be affected. Please consider the KB for the corresponding reverse proxy.

---

## New features

### Admin tasks

- **Added:** "Delete licenses" option to the "Delete devices" administrative task.
- **Added:** Configurable app binary retention and cleanup scheduling via administrative tasks. Administrators can now set a minimum retention period for app binaries, define cleanup frequency or time windows and temporarily disable the cleanup process.
- **Added:** Binary availability is now displayed per UMS server, including local cache and Distributed App Repository WebDAV servers, to detect replication inconsistencies across instances.

### Administrator application

- **Added:** UMS data source connection to an Oracle database using a TNS alias or service name. See the KB <https://kb.igel.com/en/universal-management-suite/current/ums-release-notes> for more details.

### App Proxy

- **Updated:** Security improvements.
- **Added:** Improved scheduler configuration to reduce scheduling contention.

### Cloud IdP / SSO

- **Added:** New ADFS IDP support for SSO Login.

### Default Directory Rules

- **Added:** New Default Directory Rule for OS12 devices connected via IGEL Cloud Gateway.

### Device Service

- **Added:** Template values with no value assigned are treated as "parameter not set" if the feature is configured.
- **Added:** Support for password template keys and pre-configurable credential sets, enabling secure password parameterization and simplified credential reuse across profiles.

### Installer (Linux)

- **Updated:** Apache Tomcat from version 11.0.26 to 11.0.29
- **Updated:** Elasticsearch from version 8.19.5 to 8.19.23
- **Updated:** Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2
- **Added:** Support for Amazon Linux 2023

### Installer (Windows)

- **Updated:** Apache Tomcat from version 11.0.26 to 11.0.29
- **Updated:** Elasticsearch from version 8.19.5 to 8.19.23
- **Updated:** Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2
- **Updated:** Microsoft Visual C++ Redistributable (x64) in the UMS Windows installer from 14.34 to 14.52.

### IMI (IGEL Management Interface)

- **Added:** Completely new interface with a new authentication method PAT (Personal Access Token) at a new endpoint. Please see the IGEL knowledge base for the API documentation.

### Jobs

- **Added:** Ability to execute reboot and shutdown jobs when the targeted devices are in an "idle" state. Requires IGEL OS 12.11.0 PR1 or newer.

### Unified Protocol

- **Added:** Support for file transfer status for OS12.

### UMS common

- **Added:** gMSA support for Microsoft SQL Server. The UMS Server can authenticate to Microsoft SQL Server and SQL Server clusters on Windows using a group Managed Service Account (gMSA). Active Directory manages the service account's password, so no separate SQL credentials need to be stored in UMS.
- **Added:** New DBMS local database which sets up a locally running PostgreSQL DB, which replaces the legacy embedded Derby DB, as Derby development is discontinued. For new UMS installations, the local database will be installed if selected. When upgrading UMS, the embedded DB is kept, and users can set up the new local database via UMS admin application. Users can find a migration guide in the IGEL knowledge base. Please be aware that Windows Server 2019 and Red Hat Linux 7 are not supported by the new local database.

---

## Resolved issues

### Automatic License Deployment (ALD)

- **Fixed:** Automatic license deployment did not take manually registered packs into account.

### Console, common

- **Fixed:** Dragging a device in the UMS Console could move a different selected item instead.

### IGEL Management Interface (IMI)

- **Fixed:** An issue with the IMI GET request for a view by ID.

### Installer (Linux)

- **Fixed:** On Linux systems, new files were created with the wrong group after a service restart or file upload.

### UMS common

- **Fixed:** Specific command "Convert to IGEL OS" was no longer available for registered Windows machines with installed OSCW installer.
- **Fixed:** Default values for instances defined in the Registry were not applied to instances.
- **Fixed:** When an AD user who was only imported via group reset a device to factory defaults, the tree was not updated automatically, which left the removed device in the tree and could lead to errors.
- **Fixed:** File and CIC assignments for OS12 devices failed if the custom path chosen for the `ums_filetransfer` folder contained additional folders named `ums_filetransfer`.

---

## UMS Web App

### New features

#### Advanced Search

- **Added:** Ability to assign Apps to or detach apps from the results of an Advanced Search.
- **Added:** New Advanced search filter "Device online state".

#### Apps

- **Added:** Administrators can view the synchronization status of app versions across connected servers and app repositories.
- **Added:** Administrators can manually synchronize app versions across connected servers and app repositories.

#### Automation

- **Added:** Administrators can create App Cleanup tasks to remove unused apps after a specified number of days.
- **Added:** Administrative tasks that assign or detach objects can trigger an automatic reboot afterwards.
- **Added:** Administrators can schedule device reboots for idle periods and set an execution window; devices that do not support idle reboot restart immediately.

#### Configuration

- **Added:** Administrators can select and delete multiple configuration objects at once.
- **Added:** Template Keys are now fully manageable in the UMS Web App.

#### Devices

- **Added:** Administrators can select multiple devices and perform actions on them at once.
- **Added:** Advanced Search redesign.
- **Added:** The Admin Tasks API has been updated to align with the recently introduced directory-based implementation of the Advanced Search API, ensuring consistency across both functionalities.
- **Added:** The ability to pin preferred search criteria in the UMS Web App to create recurring searches faster.

---

### Resolved issues

#### Automation

- **Added:** The Delete Devices task now offers options to remove device UNITIDs from the license pack when deleting devices.
- **Fixed:** Users without Device Attribute Permissions could not create Default Directory Rules.
- **Fixed:** The user was incorrectly asked to assign Admin Task to server during creation.

#### Configuration

- **Fixed:** Users could select "Finish upload" before the file had finished uploading.
- **Fixed:** An issue with changing default instance template values and applying them to instances.
- **Fixed:** The IDP role could not be renamed.
- **Fixed:** Users could save configurations containing invalid parameters.
- **Fixed:** TC Setup pages were not updated immediately after changes.
- **Fixed:** The Persona profiles tab in the app details did not show assigned profiles.
- **Fixed:** The filter field disappeared in Access Control when no hits were found for the filter term.
- **Fixed:** Tooltips flickered in the "Assign Object" dialog.
- **Fixed:** Profile and device configuration: Save no longer gets stuck on the loading indicator.
- **Fixed:** Users without write permissions could create template keys.
- **Fixed:** Create dialogs in User Management no longer show an unwanted glass panel overlay.

#### Devices

- **Changed:** The browser tab title now includes the localized "Shadowing" label before the device name.
- **Fixed:** The device registration time was not converted to the browser's local time zone.
- **Fixed:** After deleting a saved search in Advanced Search, the parent folder is now selected.
- **Fixed:** An issue where navigating to view devices with a specific app version installed did not pre-fill the device search filter.
- **Fixed:** The config change criterion was mapped incorrectly.
- **Fixed:** CSV export value format for "Runtime since last Boot" and "Total Operating Time".
- **Fixed:** An issue in Advanced Search where the Save and Save As buttons remained enabled when all filter criteria were removed, causing saving to fail.
- **Fixed:** Admin Tasks: saved searches did not appear.
- **Fixed:** Advanced Search: The discard changes dialog now offers the Save As action in addition to Save.
- **Fixed:** Advanced Search: Tree view item misalignment and missing icons in the directory search criterion.
- **Fixed:** Advanced Search: "Save Search as" failed on the "Searches" directory despite write permissions.
- **Fixed:** Advanced Search: The filter area now has a maximum height.
- **Fixed:** Advanced Search: "Save Search as" from the discard changes dialog now preselects a folder.
- **Fixed:** Advanced Search: Unexpected behavior of the directory search drop-down.
- **Fixed:** Advanced Search: Misbehavior when saving an advanced search.
- **Fixed:** Removed the mock "Active Security Level" property from the device list and device card badge.

#### Dual Boot

- **Fixed:** The Emergency Mode empty state was displayed incorrectly in dark mode, and event statuses were mistranslated in German and French.
```

----

## 2026-11-27 - [12.15.110](Readme-12.15.110.txt)

```
=============================================================================
IGEL Universal Management Suite
=============================================================================
Version 12.15.110
Release date: 27.11.2026

HTML version of this Readme is available at:  https://kb.igel.com/en/universal-management-suite/current/ums-release-notes

=============================================================================
Supported environment:
=============================================================================

UMS Server: 

Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 154.0+
Mozilla Firefox 154.0+
Google Chrome 155.0+

=============================================================================
Known issues and important information:
=============================================================================

After Reset to Factory Defaults by a non-imported AD user, the UI/tree is not automatically refreshed. The device may remain visible despite its changed state, and selecting it before refreshing the tree may trigger error messages.

=============================================================================
New features:
=============================================================================

[Installer (linux)]
- Updated: Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2

[Installer (windows)]
- Updated: Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2

=============================================================================
Resolved issues:
=============================================================================

[Device Connector]
- Fixed: UMS permanently disconnect and reconnect to ICG

=============================================================================
# UMS Web App #
=============================================================================
=============================================================================
Resolved issues:
=============================================================================

[Devices]
- Fixed: Issue where device cards incorrectly displayed an "Active Security Level false" badge. 
```

----

## 2026-11-16 - [12.15.100](Readme-12.15.100.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server: 

Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.

	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 154.0+
Mozilla Firefox 154.0+
Google Chrome 155.0+

=============================================================================
Known issues and important information:
=============================================================================

After Reset to Factory Defaults by a non-imported AD user, the UI/tree is not automatically refreshed. The device may remain visible despite its changed state, and selecting it before refreshing the tree may trigger error messages.

=============================================================================
New features:
=============================================================================

[Console, common] 
- Removed: Third Party Licenses menu entry from the UMS Console Help menu.

[Installer (linux)] 
- Updated: Apache Tomcat from version 11.0.24 to 11.0.26 
- Updated: Azul Zulu JRE from version 21.0.12+8 to 21.0.12.1+1 

[Installer (windows)] 
- Updated: Apache Tomcat from version 11.0.24 to 11.0.26 
- Updated: Azul Zulu JRE from version 21.0.12+8 to 21.0.12.1+1 

[UMS common]   
- Added: Some administrator settings can now be set through external configuration (file / environment variables). See the KB   for more details. 
- Removed: Microsoft Windows Server 2019 (64 bit) from supported environments.

=============================================================================
Resolved issues:
=============================================================================

[Admin tasks]
- Fixed: Administrative tasks configured to repeat every n minutes were not executed between the top of the hour and the configured start minute.

[App Proxy] 
- Fixed: Issue where archived or hidden Applications were still appearing in results. Data retrieval now correctly respects filter preferences across all views. 
- Fixed: DB connection pool exhaustion.

[Cloud IdP / SSO] 
- Fixed: Disconnects caused by reset_to_factory being executed by a non-superuser. 

[Configuration Dialog]
- Fixed: Unchanged values in the configuration dialog are no longer incorrectly marked as modified. 

[Default Directory Rules] 
- Fixed: Incomplete label. 

[Device Connector]
- Changed: Qualify HTTP 401 on device connects with WWW-Authenticate reason, so that a device can distinguish "you are no longer registered here" from "I cannot authenticate you right now" and avoid unintended release of UMS information. 

[Device Service] 
- Fixed: When the OS send an empty magic_number, we do set value to default value.

[License Service] 
- Changed: License status lookups are now cached briefly, reducing server load with no change in behavior for users. 

[UMS common] 
- Fixed: Improved performance of the OAuth2 token introspection endpoint.
- Fixed: Synchronization between UMS servers failed for files whose names contained spaces. 

[View Service] 
- Fixed: Search filter for device attribute number.

[WebDAV]
- Fixed: Files larger than a few megabytes could not be synchronized in a distributed/HA environment.

=============================================================================
# UMS Web App #
=============================================================================
=============================================================================
New features:
=============================================================================

[Apps]
- Added: The servers and repositories hosting an app version's binaries are now shown via the version card.

[Configuration]
- Added: Quick Assign now shows object paths.

[Devices]
- Added: Secure remote terminal sessions are now available for devices running IGEL OS 12 or later.
- Added: File transfer status is now available in device details.
- Added: Assignment dialogs now show object paths.
- Added: FIPS status is now displayed on device cards.

[IGEL Managed Hypervisor]
- Added: Left navigation tab available now to user IGEL Managed Hypervisor section.
- Added: External storages can be managed now under IMH > External Storages.
- Added: Create, Update and Delete External Storages for managing your IMH exported images.
- Added: Exporter Image Inventory - Manage images that were exported from the IMH Exporter.
- Added: Image lifecycles are now manageable from Exporter Image Inventory. Cycle through Deploy, Publish and Retire images.
- Added: VM Management is now available as part of IMH - Perform Start, Stop, Backup, Restore, Reimage, Wipe actions per VM or select multiple VMs to perform bulk Start all, Stop all operations.
- Added: Image details now available when selecting an image. It showcases the complete image metadata and a list of all VMs using this image.
- Added: Profile configuration now allows selection of External Storage and Image + Version for a IMH VM profile. 

[Misc] 
- Added: Quick Search: search for Devices, Profiles, Priority Profiles, Persona Profiles, CICs, Files, and directories.
- Added: Quick Search: jump to the selected Devices, Profiles, Priority Profiles, Persona Profiles, CICs, and Files. 
- Added: Updated the Side Navigation and Top Toolbar for improved usability. 

=============================================================================
Resolved issues:
=============================================================================

[Automation]
- Fixed: Administrative tasks scheduled to repeat every "x" minutes missed executions after the start of each hour.
- Fixed: Jobs could not be created when a time was specified in the cancellation criteria.
- Fixed: Server selection was sometimes unavailable when creating admin tasks in installations with multiple servers.
- Fixed: Newly created admin tasks were not automatically selected in the sidebar.
- Fixed: Job counts in the navigation tree included Dual Boot Events.
- Fixed: The "Never" execution option is no longer available for jobs; set a job to Inactive instead.

[Configuration]
- Changed: Profiles can now be created based on any version of an app if at least one version is configurable.
- Changed: Folders now appear faster when assigning profiles.
- Changed: Files moved to the Recycle Bin are now hidden from profile views and reappear when restored.
- Fixed: Confirmation dialog for app version changes in the Profile Configurator was missing.
- Fixed: Renaming Template Keys.

[Devices]
- Added: Devices are now reindexed when their directory is renamed.
- Added: A warning is now displayed when BCrypt is enabled while FIPS devices are registered.
- Added: A warning is now displayed when FIPS devices are registered, explaining that assigning apps may affect FIPS compliance.
- Changed: Device states now load faster.
- Changed: Invalid network names were accepted when renaming devices with automatic network-name adjustment enabled.
- Fixed: The TCP scanning option was ignored when scanning the local network or an IP range.
- Fixed: Errors occurred when saving an EST CA Proxy configuration.
- Fixed: The device's "Assign Object" dialog could remain stuck loading when a large number of profiles existed.

[Dual Boot]
- Added: All devices on the current page can now be selected at once.

[Misc]
- Changed: The interface now responds faster during normal use.
- Changed: Large object selection trees now load and scroll more smoothly.
- Fixed: Authentication tokens were written to error logs when connections failed.
- Fixed: Scrollbars were displayed incorrectly in Firefox.
- Fixed: Authentication failures could cause an endless redirect loop.
```

----

## 2026-11-11 - [12.14.120](Readme-12.14.120.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server: 

Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.

	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 151.0+
Mozilla Firefox 154.0+
Google Chrome 151.0+

=============================================================================
Resolved issues:
=============================================================================

[UMS common]

- Fixed: Security issues.
```

----

## 2026-11-11 - [12.13.140](Readme-12.13.140.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server:

Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client:

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit)
Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. Support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 149.0+
Mozilla Firefox 152.0+
Google Chrome 149.0+

=============================================================================
Resolved issues:
=============================================================================

[UMS common]
- Fixed: Security issues.
```

----

## 2026-10-08 - [12.14.110](Readme-12.14.110.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server: 

Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 151.0+
Mozilla Firefox 154.0+
Google Chrome 151.0+

=============================================================================
Resolved issues:
=============================================================================

[Automatic License Deployment (ALD)] 
- Fixed: Add-on licenses were not automatically deployed when a device was in certain license states.
  Note: If you have used the "Deploy/Exchange device licenses" administrative task as a workaround for the issue with deploying add-on licenses and wish to continue running the task regularly, 
  it is recommended—for performance reasons—to run it no more frequently than every few hours, rather than every few minutes. 
```

----

## 2026-10-08 - [12.13.130](Readme-12.13.130.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server:

Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client:

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit)
Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. Support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 149.0+
Mozilla Firefox 152.0+
Google Chrome 149.0+

=============================================================================
Resolved issues:
=============================================================================

[Automatic License Deployment (ALD)] 
- Fixed: Add-on licenses were not automatically deployed when a device was in certain license states.
  Note: If you have used the "Deploy/Exchange device licenses" administrative task as a workaround for the issue with deploying add-on licenses and wish to continue running the task regularly, 
  it is recommended—for performance reasons—to run it no more frequently than every few hours, rather than every few minutes. 
```

----

## 2026-09-09 - [12.14.100](Readme-12.14.100.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server: 

Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.

	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:
Microsoft Edge 151.0+
Mozilla Firefox 154.0+
Google Chrome 151.0+

=============================================================================
New features:
=============================================================================

[Installer (linux)]
- Updated: Apache Tomcat from version 11.0.22 to 11.0.24
- Updated: Azul Zulu JDE from version 21.0.11+10 to 21.0.12+8

[Installer (windows)]
- Updated: Apache Tomcat from version 11.0.22 to 11.0.24
- Updated: Azul Zulu JDE from version 21.0.11+10 to 21.0.12+8

[UMS common]
- Added: Enhanced logging during upload apps process.
- Added: Mitigation logic for burst bulk requests (e.g., full application/binary-repository refreshes triggered in quick succession are now merged into a single run), preventing redundant load on the App Portal.
- Added: Coordination between synchronization jobs in multi-node UMS deployments, so only one node performs a given sync at a time, reducing load on the database.
- Added: Automatic retry for transient network errors and temporary portal unavailability (HTTP 429/502/503/504) on read requests, reducing sync failures.


=============================================================================
Resolved issues:
=============================================================================

[AD / LDAP integration]
- Fixed: Permission calculation of template keys for IdP users.

[Automatic License Deployment (ALD)]
- Fixed: When an IMH 2.0 license was deployed and several valid packs were present, it could be that not the correct pack was used in accordance with the defined order.

[Cloud IdP / SSO]
- Fixed: Improved AD group resolution in large multi-domain forests via LDAP connection reuse.

[Device Service]
- Fixed: App partition size is included in app export. App metadata imports now show the correct app size.
- Fixed: Online devices were shown as offline.

[License Service]
- Fixed: Deployment of IMH 2.0 licenses failed when a PostgreSQL database was configured.

[UMS common]
- Fixed: Security issues.

[UMS common]
- Fixed: IMH 2.0 licensing failed in air-gapped scenario when vmid was in lower case.

[auth]
- Fixed: Improved AD group resolution in large multi-domain forests via LDAP connection reuse.

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Devices]
- Added: The "Update on Shutdown" command is now available for IGEL OS 12 devices.

[Unified Logging]
- Added: All actions performed in BC&DR Emergency Mode are now logged.

=============================================================================
Resolved issues:
=============================================================================

[Automation]
- Fixed: The application froze when expanding default directory rules with a large amount of data.
- Fixed: Job schedules with day-of-week repetition were not saved or displayed correctly.
- Fixed: The Active toggle for jobs was inverted, so creating an active job resulted in an inactive job and vice versa.

[Configuration]
- Fixed: The Recycle Bin dialog did not display all information correctly.

[Devices]
- Changed: The Shadow button is now disabled for devices that are currently running Windows.
- Changed: The badge on a device now reads "New settings available" instead of "Update available".
- Fixed: The Recycle Bin dialog did not display all information correctly.
- Fixed: The "Restore Virtual Machines" dialog in the IGEL Managed Hypervisor (IMH) did not show any available backups.
- Fixed: The label for total usage time was displayed incorrectly.

[Dual Boot]
- Fixed: Animations on the BC&DR dashboard were rendered incorrectly.
```

----

## 2026-09-09 - [12.13.120](Readme-12.13.120.txt)

```
=============================================================================
IGEL Universal Management Suite
=============================================================================
Version 12.13.120
Release date: 09.09.2026

HTML version of this Readme is available at:  https://kb.igel.com/en/universal-management-suite/current/ums-release-notes

=============================================================================
Supported environment:
=============================================================================

UMS Server:

Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client:

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit)
Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. Support for Apache Derby will end in a later UMS version.

	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 149.0+
Mozilla Firefox 152.0+
Google Chrome 149.0+

=============================================================================
Resolved issues:
=============================================================================

[UMS common]
- Fixed: Security issues.
```

----

## 2026-08-20 - [12.13.110](Readme-12.13.110.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server:

Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client:

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit)
Microsoft Windows Server 2019 (64 bit)
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):

Microsoft SQL Server 2017 (with cluster support)
Microsoft SQL Server 2019 (with cluster support)
Microsoft SQL Server 2022 (with cluster support)
Oracle 19c (with cluster support)
Oracle 21c (with cluster support)
PostgreSQL 11–18
Apache Derby 10.9–10.14
Amazon Aurora PostgreSQL (compatible with PostgreSQL 11–18)
Azure SQL Managed Instance

Regular support for Apache Derby has expired. Support for Apache Derby will end in a later UMS version.

	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:

Microsoft Edge 149.0+
Mozilla Firefox 152.0+
Google Chrome 149.0+

=============================================================================
Resolved issues:
=============================================================================

[App Proxy]

- Fixed: Out-of-memory crashes on the applications endpoint under high load by optimizing JSON processing to reduce memory usage.

[Automatic License Deployment (ALD)]

- Fixed: Improved performance of automatic license deployment.

[Server, common]

- Fixed: Resolved an issue that prevented JavaMelody from generating and collecting performance metrics in some backend services.

[Unified Protocol]

- Fixed: An update of system information is only written to the DB if the checksum is different from the stored one for the pushsysinfo command.

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
Resolved issues:
=============================================================================

Configuration:

- Fixed: An issue where CUPS printer manufacturer and model lists were displayed with a delay in TC Setup.

[Misc]

- Changed: The "Open Knowledge Base" link now opens in English regardless of the application language.
- Fixed: A misconfigured class was preventing the successful use of JavaMelody (debugging/monitoring tool).
```

----

## 2026-07-31 - [12.13.100](Readme-12.13.100.txt)

```
=============================================================================
Supported environment:
=============================================================================

UMS Server: 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 19c (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Regular support for Apache Derby has expired. The support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:
Microsoft Edge 149.0.+
Mozilla Firefox 152.0.+
Google Chrome 149.0.+

=============================================================================
Important Information:
=============================================================================

- Removed: Windows Server 2016 and Ubuntu 20.04 from supported environments.
- Removed: Microsoft SQL Server 2016 from supported backend databases.
 	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en
	
[App Proxy]
- Action required: After updating to UMS 12.13.100, environments that require a proxy for Distributed App Repositories (currently via the Cloud Services proxy or a workaround) must configure the new DAR proxy setting under Apps > Settings > UMS > Update Proxy > Manage Binary App Repositories; otherwise, DAR communication may stop working.

=============================================================================
Known issues:
=============================================================================

[UMS]
- The IMH VM license model does currently not support air-gapped scenarios.

=============================================================================
New features:
=============================================================================

[App Proxy] 
- Added: We now have the possibility to configure a Proxy for each App Repository defined in a Distributed App Repository setup.      
- Updated: nimbus-jose-jwt dependency from v9.48 to latest available v10.0.2 

[Cloud IdP / SSO] 
- Added: Possibility to disable 'offline_access' scope for IDP usage.  

[Installer (linux)] 
- Updated: Azul Zulu JDE from version 21.0.10+7 to 21.0.11+10 
- Updated: Apache Tomcat from version 11.0.21 to 11.0.22 

[Installer (windows)] 
- Updated: Azul Zulu JDE from version 21.0.10+7 to 21.0.11+10 
- Updated: Apache Tomcat from version 11.0.21 to 11.0.22 

[UMS common] 
- Updated: Spring Security to version 7.0.5 
- Updated: Spring to version 7.0.6 
- Updated: Spring Boot to version 4.0.5 

[UMS] 
- Added: New default directory rule 'is a BC&DR device'.
- Added: New default directory rule 'Active OS'. 
- Added: New default directory rule 'Intended Emergency Mode'. 
- Added: New default directory rule 'Reported Emergency Mode'. Indicates that the last switch to emergency mode was successful. 

=============================================================================
Resolved issues:
=============================================================================

[App Proxy] 
- Changed: Added support for a higher number of concurrent interactions with the database.
- Fixed: Out-of-memory crashes on the applications endpoint under high load by optimizing JSON processing to reduce memory usage.
- Fixed: Missing log entries for app synchronization with binary repositories. When a newly imported app is synced with a repository target, the synchronization activity is now properly logged in the App Proxy logs. 
 
[Cloud IdP / SSO]
- Fixed: UMS Console disconnect behavior. In some customer environments, it could happen that the UMS user was disconnected after 15 minutes.      
- Fixed: Logout behavior now works consistently for both local and SSO users. 

[Console, common] 
- Fixed: Connecting with an older UMS console version to UMS Server version 12.13 or newer resulted in a 'No enum constant ...' error message instead of a message indicating that Server and Console version are not matching. This cannot be fixed for already released versions but is now fixed for UMS Consoles 12.13 and newer. 

[Default Directory Rules] 
- Fixed: In some situations, a deadlock occurred when the default directory rules were applied, and a 'connected via reverse proxy' rule was configured. 
 
[Device Service] 
- Fixed: If a profile with 'overwrite sessions' was assigned, it could happen that some system settings were hidden. 
- Fixed: Standardized all timestamp handling to UTC across services to ensure consistency. 
- Fixed: Parameter 'network.vncserver.secure_mode' was not handled correctly in the configuration dialog.      
- Fixed: Settings from a device were not persisted in the UMS if they are defined on the device and sent to a newly started UMS. 

[IMI, server] 
- Fixed: IMI template assignment responses are now always returned in English and are no longer translated 

[Installer (linux)] 
- Fixed: UMS Installer was delivering wrong error message on some Linux distributions.

[Server, common] 
- Fixed: Resolved an issue preventing email addresses from being used in Subject DN. 

[UMS common] 
- Fixed: Many errors related to license service appeared in the logs when a restricted user logged in to UMS Console. 
- Fixed: In some cases, devices have received both an ISL and a WE license. 

[Unified Protocol] 
- Fixed: In case an OS12 device is offline deleted, the device will now deregister after the next connection. 

[View Service] 
- Fixed: For customers with more than 30 concurrent logged in users it could happen, that devices in Web UMS searches were still visible after removing the read permission for those devices. They were visible for a maximum time of 24 hours (till the elastic search index has been recreated for those devices). 

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Apps] 
- Added: Users can now view all profiles that use a selected app version. 
- Added: Support for configuring a dedicated proxy for Distributed App Repository (DAR). 

[Automation] 
- Added: BC&DR criteria are now available in Default Directory Rules: Is BC&DR Device, Current Active OS, Emergency-Mode (intended), and Emergency-Mode (reported). 

[Configuration] 
- Added: Persona Desktop Badge now shown for indirectly assigned Persona Profiles.
- Added: 'Use offline_access scope' checkbox to the IdP Configuration sidebar. This option allows administrators to add or exclude the offline_access scope in OpenID Connect authentication requests. The checkbox is enabled by default.
- Added: Template Keys (TKs) can now be assigned to parameters of type singleParamList in the Web App. 

[Devices] 
- Added: IMC: Device Details now displays all containers on the device and allows users to send commands to start, stop, or update containers while also viewing their current status.
- Added: At Device List we now have a new card variant: medium - all information. 
- Added: UMS Web App Administrators can now remotely manage IGEL Managed Containers directly from the UMS Web App. 
- Added: Device Cards now display a BC&DR Windows badge for BC&DR capable devices currently running Windows OS. 

[Emergency Mode] 
- Added: Business Continuity and Disaster Recovery (BC&DR) is now supported. 

=============================================================================
Resolved issues:
=============================================================================

[Apps] 
- Fixed: Users could not create more than one app repository with a linked proxy.  
- Fixed: In App dependencies section was displayed "null" instead of a digit. 

[Automation] 
- Added: The Administrative Tasks table now includes a Next Execution column.  
- Fixed: Sorting in the Administrative Tasks table did not work correctly. 
- Fixed: The Automation panel could not be collapsed. 
- Fixed: Importing Default Directory Rules failed if the target directory was not available in the device tree. 
- Fixed: The Default Directory Rules page displayed an error message when a user had no permission on Device Attributes and only had access to Default Directory Rules. 
- Fixed: Editing Administrative Tasks did not work properly. 
- Fixed: Unable to select a single Advanced Search when assigning a job. 

[Configuration] 
- Fixed: Deleting a file that was still assigned to a profile could leave an invalid file reference and cause an error in the profile's Contained Files section. 
- Fixed: Deleting a duplicate file from Files could remove the original file instead of the selected duplicate when the Recycle Bin was disabled. 
- Fixed: Folder will be displayed immediately when a profile is assigned to a folder in UMS. 
- Fixed: inconsistency between context menu and toolbar commands, where available actions could differ due to mismatched device data from the backend API. 
- Fixed: File duplicates for Persona Profile with a Corporate Identity Customization after the import. 
- Fixed: CIC Configurator – activation switches showed incorrect state after loading the dialog. 
- Fixed: Problem when an App is installed with a selected version with a Profile that is inside a Persona Profile. 
- Fixed: Issue that taking a screenshot (Print Screen) in a profile editor incorrectly toggled settings to enabled. 

[Devices] 
- Changed: Server Info & Log Files is now the second-to-last step in the Save Support Information dialog.  
- Changed: The Device Card was redesigned to improve responsiveness and display enabled features. 

[System] 
- Fixed: The infrastructure list did not display a scrollbar, causing some entries to be hidden from view. 
- Fixed: The UMS web search did not display the related licensed devices. 

[Search] 
- Fixed: The device list did not automatically scroll to a selected device located further down in a folder with many devices. 
- Fixed: Refreshing the browser while WUMS search indexing was in progress could cause the navigation sections to disappear or the page to become blank. 

[Misc] 
- Fixed: Users could not change their password. 
```

----

## 2026-07-02 - [12.12.110](Readme-12.12.110.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2016 (64 bit)			
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Regular support for Windows Server 2016 and Ubuntu 20.04 has expired. Starting with UMS 12.13.100 in Q3 2026, IGEL will no longer support these operating systems.
 	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 19c (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Regular support for Microsoft SQL Server 2016 and Apache Derby has expired. Starting with UMS 12.13.100 in Q3 2026, IGEL will no longer support Microsoft SQL Server 2016. The support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+

=============================================================================
New features:
=============================================================================

[Device Service] 
- Added: New static template key ${DEVICENAME} for OS12 profiles referencing the UMS name of the device.
         Note: for OS11 profiles you can select the new template key in the UMS Web App, but since this is an OS12 only feature, it will not work for OS11 devices.

=============================================================================
Resolved issues:
=============================================================================

[Cloud IdP / SSO] 
- Fixed: Token refresh performance was improved. User authentication validation is now optimized to run once per refresh, eliminating duplicate AD/LDAP lookups and IDP provider calls.

[UMS common] 
- Fixed: Shadowing failed when the user did not have read permission for the configured ICG server, even though this permission is not required for shadowing.  
- Fixed: Endpoint for checking the current UMS Server state was no longer working. 

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
Resolved issues:
=============================================================================

[Devices] 
- Fixed: The Shadow Device button was incorrectly enabled for devices that do not support shadow mode. 
- Fixed: The wrong device name was displayed in the shadow confirmation dialog.  
- Fixed: Exporting profile or device settings was not possible via the context menu. 
- Fixed: The "Save Support Information" dialog did not progress correctly for devices and device folders, preventing support information from being saved. 
- Fixed: UMS Web App Support Bundle Export did not collect some TC logs. 

```

----

## 2026-06-10 - [12.12.100](Readme-12.12.100.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2016 (64 bit)			
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Oracle Linux 8 (64 bit)
Oracle Linux 9 (64 bit)
Oracle Linux 10 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Regular support for Windows Server 2016 and Ubuntu 20.04 has expired. Starting with UMS 12.13.100 in Q3 2026, IGEL will no longer supports these operating systems.
 	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 19c (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Regular support for Microsoft SQL Server 2016 and Apache Derby has expired. Starting with UMS 12.13.100 in Q3 2026, IGEL will no longer support Microsoft SQL Server 2016. The support for Apache Derby will end in a later UMS version.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+


=============================================================================
Important Information:
=============================================================================

[ums]
- Changed: Passwords of local UMS users are now hashed with a more secure hash algorithm. Existing user passwords are re-hashed after successful login of the users.
	Important: Please backup the database before updating to this version.
	

=============================================================================
New features:
=============================================================================

[Cloud IdP / SSO]
- Added: Configuration support for enabling or disabling the 'Remember Me' option and defining its duration in days. 

[Devices]
- Added: New Persona Profiles mapped to IDP roles which allow the administrator to configure a granular desktop for different personas. 

[Installer (linux)] 
- Updated: Azul Zulu JRE version 21.0.10+7 (minor update) 
- Updated: Apache Tomcat from version 10.1.52 to 11.0.21 

[Installer (windows)] 
- Updated: Azul Zulu JRE version 21.0.10+7 (minor update) 
- Updated: Apache Tomcat from version 10.1.52 to 11.0.21 

[UMS common]
- Added: Configuration flag to force BCrypt password hashing for OS12 device settings instead of SHA512. 
- Updated: Spring Security to version 7.0.5 
- Updated: Spring to version 7.0.6 
- Updated: Spring Boot to version 4.0.5 
- Added: Support for backend database Oracle 19c (with Cluster Support)
- Added: Support of SCEP CAs for feature UMS as CA Proxy (base_system 12.9.0 or higher required). 
- Added: UMS Support for Oracle Linux 8


=============================================================================
Resolved issues:
=============================================================================

[App Proxy]
- Fixed: Exceptions were not properly logged 
- Fixed: AppProxy now validates applications at the file level instead of relying solely on application folder existence. Validation includes checks for both file existence and file size, ensuring that missing or incomplete application files are correctly detected and synchronized. 
- Changed: AppProxy improved performance by reducing memory consumption during endpoint call with App Portal 

[Console, common]
- Fixed: Wrong formatting of labels in the login dialog. 

[Device Connector] 
- Fixed: In case a Reverse Proxy forwards empty Client Certificate Header to the UMS the device onboarding would fail.

[IGEL Management Interface (IMI)]
- Fixed: Deleting IGEL OS 12 devices via IMI could intermittently fail, leaving devices in the UMS database. 

[UMS common] 
- Fixed: In some environments, errors occurred during certificate generation (Web, Cloud Gateway). 

[ums]
- Changed: Passwords of local UMS users are now hashed with a more secure hash algorithm. Existing user passwords are re-hashed after successful login of the users.
 	Important: Please backup the database before updating to this version. 
- Fixed: Under certain circumstances too many device license requests were created. 




=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Automation] 
- Added: Configure Admin tasks is now available in the Web App. 
- Added: Default Directory Rules in UMS Web App. 

[Configuration] 
- Added: Profile export now supports starting the path from the selected folder. 
- Added: Option to enable Persona Profiles in UMS Features (System -> Settings -> UMS Features). 

[Devices] 
- Added: Users can now switch shadowing modes between automatic window fit and browser-controlled zoom/navigation. 
- Added: SCEP protocol support is now available in CA Proxy.

=============================================================================
Resolved issues:
=============================================================================

[Apps] 
- Changed: The system prevents importing a new app version if its type does not match the existing version. 
- Fixed: Certain buttons were incorrectly clickable for users without necessary permissions. 
- Fixed: Send and Receive actions in Jobs appeared in the wrong order. 
- Fixed: The tooltip in Job Details was not displayed. 

[Automation] 
- Changed: The "Used Mass-Deployment Keys" option was removed from the First Authentication Key filter, as it is no longer used. 

[Configuration] 
- Fixed: Web UMS would get stuck when assigning a profile. 
- Fixed: The Configuration tab displayed folders that users did not have permission to view. 
- Fixed: Synchronization of added files in a distributed UMS. 
- Fixed: Using a Template Key for an instance parameter resulted in the creation of a double instance. 
- Fixed: The left navigation list did not refresh when using the header navigation. 
- Fixed: Template Key icon was not shown correctly for changes in Config Dialog. 

[Devices] 
- Fixed: When deleting folders, folder that has been vetoed where shown to also be able to be deleted and could be deleted. 
- Fixed: When scrolling through the list of directories, it was not possible to see the last items. 
- Fixed: The shadowing button for a device was not consistently enabled, even when permitted. 
- Fixed: The confirmation dialog was not displayed when exiting CA Proxy without saving changes.
- Fixed: The device scanning dialog did not always display the results. 
- Fixed: The Send Message dialog was displayed incorrectly. 
- Fixed: When scrolling through the list of directories, it was not possible to see the last items. 

[Search]
- Fixed: The UI did not display newly added filters correctly.

[System] 
- Changed: The permission check to configure the Automatic License Deployment and test the connection to the License Portal is now on the nodes directly instead of the parent node.
- Fixed: Folder entries in Automated Targets are anonymized for users without read permission. 
- Fixed: The system page did not allways check user permissions correctly for the Infrastructure and Licenses tabs. 

[Unified Logging] 
- Changed: Performance improvement while indexing log messages. 

[Misc] 
- Added: Configuration option to define the duration of the "Stay logged in" session (1–90 days) in User Management Settings.
- Changed: Login notification is shown if resolved groups exceed 50. 
- Added: Configuration option to define the duration of the "Stay logged in" session (1–90 days) in User Management Settings.
- Updated: Angular was updated to v21. 

```

----

## 2026-03-31 - [12.11.100](Readme-12.11.100.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2016 (64 bit)			
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Regular support for Windows Server 2016 and Ubuntu 20.04 has expired. Starting with UMS 12.12.100 in Q3 2026, IGEL will no longer supports these operating systems.
 	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 18
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Regular support for Microsoft SQL Server 2016 has expired. Starting with UMS 12.12.100 in Q3 2026, IGEL will no longer supports these operating systems.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+

=============================================================================
Security Fix:
=============================================================================

Fixed: - An HTTPS endpoint in UMS disclosed multiple files without authentication.

=============================================================================
New features:
=============================================================================

[Installer (linux)]
- Updated: Apache Tomcat from version 10.1.48 to 10.1.52
- Updated: Azul Zulu JDK from version 21.0.8+9 to 21.0.10+7

[Installer (windows)]
- Updated: Apache Tomcat from version 10.1.48 to 10.1.52
- Updated: Azul Zulu JDK from version 21.0.8+9 to 21.0.10+7

[UMS common]
- Added: UMS now supports PostgreSQL versions 16, 17 and 18.

[App Proxy]
- Changed: UMS is used as App update proxy by default on new installations.

=============================================================================
Resolved issues:
=============================================================================

[Administrator application]
- Fixed: JDBC Parameters dialog in UMS Administrator now stays in front and is clickable when adding a SQL Server data source. 

[Advanced Search]
- Fixed: Advanced Searches were not available in UMS Console for assignments (e.g. for jobs or administrative tasks) when not the UMS Superuser was logged in.

[App Proxy] 
- Fixed: Private apps which are deleted in the Web App were not removed from the cache. 

[Cloud IdP / SSO] 
- Changed: If a user was disconnected from the UMS console due to expired access token, previously a warning dialog was shown. To avoid confusion, this is now changed to an info dialog prompting the user to reconnect. 
- Changed: Prevent access for external (AD/IDP) users without permission.
- Fixed: Issue caused by simultaneous writes to the AD/LDAP keystore. 
- Fixed: LDAP request cancellations during browse-user group lookups.

[Console, administration section] 
- Fixed: Incomprehensive exception was shown when a user with no read permission selected a node at the UMS Administration section. 

[Console, common] 
- Fixed: Shadowing of OS 12 devices which are connected over an ICG with Proxy wasn't possible.
- Fixed: The offline documentation could no longer be displayed with the UMS internal PDF viewer. 
  
[Device Service] 
- Fixed: App repository for Cluster URL needs separate certificate uploaded, even if the cluster address is a local UMS address. 
- Fixed: Template key values did overwrite priority profiles. 
- Fixed: Some app repositories were not sent to the device, in particular, if additional repositories were defined by profiles. 
- Fixed: Local settings of profile could not be deleted if the profile was unassigned from device. Settings were removed from the database when the device sent its local setting to the UMS. 
- Fixed: Non-configurable apps were marked as configurable when they were entered by the device.

[IGEL Cloud Gateway (ICG)] 
- Fixed: The IGEL Cloud Gateway (ICG) can now be uninstalled even when the connection to the server is lost. 
- Fixed: Incorrect ICG connection status was shown in event logs. 
  
[Shared Workplace Feature] 
- Fixed: Failed UMS as Identity Broker logons could result in a locked user in AD. 
  
[UMS common] 
- Fixed: In some cases, sessions (Citrix, Horizon, ...) which are defined by a profile but refined with settings on the device are not deleted if the device is moved to another folder or the underlying profile is deleted. 
- Fixed: In the UMS console, some features may not be available even if a sufficient license was present, if multiple UMS licenses were registered. 
- Fixed: Save support information and save device files for support checked for the not needed permission for mail settings. 
- Fixed: Asset history entries in the database used a wrong ID generator. 

[Unified Protocol] 
- Fixed: Shadowing of OS 12 devices which are connected over an ICG with Proxy wasn't possible. 

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Automation] 
- Added: Immediate execution of Jobs from WebApp. 

[Devices] 
- Added: If multiple backups are configured and present, the user can now select a specific backup when restoring a virtual machine. (IGEL Managed Hypervisor) 

[Misc]
- Added: Option to disable the feature to "Stay logged in for 30 days". (User Management -> Settings -> Login Options) 

[User Management] 
- Added: Option to set Administrative permissions (Administration tree in UMS Console) for users and groups in UMS Web App. 

=============================================================================
Resolved issues:
=============================================================================

[Apps] 
- Fixed: Performance issue when a new base system was registered. 

[Automation]
- Changed: Added new button in the Job details header to execute a job. 
- Fixed: License calculation for Jobs was not completely correct. 
- Fixed: Filter functionality in Execution History dialog was not working. 
- Fixed: While creating a job it was possible to advance to next step without name and command fields filled.
- Fixed: Non-Imported AD users were not able to create a Job.

[Configuration] 
- Fixed: A filter button was shown even though there was only one object type. 

[Devices]
- Changed: While shadowing a device, the zoom-rate will no longer be fixed. The user can zoom in and out via standard browser functionality.  
	   For multi-monitor setups, the user can also scroll to all available monitors. 
- Fixed: Password prompt was not always shown during shadowing via ICG. 
- Fixed: Shadowing over ICG with proxy did not use proxy configuration.
- Fixed: Shadowing over ICG did not work for OS11 devices if proxy was configured.
- Fixed: Did not scroll to selected device in the list. 
- Fixed: Device attributes could not be created in some cases. 
- Fixed: HA Support bundle did not include logs of devices connected to other servers.

[System]
- Changed: Paths in License Pack Rules tab are now clickable links for quick navigation to rule locations. 
- Changed: Path for Hardware is clickable now. 
- Changed: Better visual indication for expired License-Packs. 

[Search] 
- Fixed: Filtering with a device attribute of type "List" did not work. 
- Fixed: Device registration date column was sometimes empty after update. 
- Fixed: When clicking the "Show devices for version" link in App page, the request was not displayed.
- Fixed: Searches could not be executed when at least one device was in the recycle bin. 

[Unified Logging] 
- Fixed: Indexer error with oversized log lists. 

[Configuration Dialog] 
- Fixed: Display position was not applied when the second screen was aligned to the bottom.
- Fixed: Leading and trailing spaces were not displayed for saved parameter values that allow these spaces.
```

----

## 2026-01-15 - [12.10.100](Readme-12.10.100.txt)

```

=============================================================================
Supported environment:
=============================================================================

UMS Server:

Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 

Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 
Microsoft Windows Server 2016 (64 bit)			
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Regular support for Windows Server 2016 and Ubuntu 20.04 has expired. Starting with UMS 12.12.100 in Q3 2026, IGEL will no longer supports these operating systems.
 	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


Backend database (DBMS):

Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Regular support for Microsoft SQL Server 2016 has expired. Starting with UMS 12.12.100 in Q3 2026, IGEL will no longer supports these operating systems.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


Browser:

Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+

=============================================================================
New features:
=============================================================================

[Admin tasks] 

- Added: Administrative task for device license deployment / device license exchange. 

[Administrator application] 

- Added: UMS Admin CLI Commands  
	- enc encrypt -p “testExample“
	- enc encode -f "/home/IGEL/test.user/Downloads/test/test.ksbak" 

[IGEL Cloud Gateway (ICG)] 

- Added: Support for ED25519 keys in ICG remote installations. 

[Installer (linux)] 

- Updated: Apache Tomcat from version 10.1.46 to 10.1.48 
- Updated: Azul Zulu JDK from version 17.0.15+6 to 21.0.8+9 
- Updated: Elasticsearch version from 7.17.27 to 8.19.5 

[Installer (windows)] 

- Updated: Apache Tomcat from version 10.1.46 to 10.1.48 
- Updated: Azul Zulu JDK from version 17.0.15+6 to 21.0.8+9 
- Updated: Elasticsearch version from 7.17.27 to 8.19.5 

[Unified Protocol] 

- Added: Support for restoring backup for IMH feature. 

=============================================================================
Resolved issues:
=============================================================================

[AD / LDAP integration] 

- Fixed: No permissions were shown for an AD user which logs on with different cases. The case sensitivity for logon was updated to case insensitive how it is expected.

[Cloud IdP / SSO] 

- Fixed: AD group lookup always relies on the browse user account 
- Fixed: When a default proxy is enabled in the UMS proxy server, all outgoing external communication — including IdP discovery and IdP login — is automatically routed through this proxy. 
- Fixed: Users are now correctly forwarded to the information page after login instead of seeing a blank page.

[Device Service] 

- Fixed: CICs with Wallpaper used in Multi-CIC sometimes caused problems to send settings to the device. 
- Fixed: Setting values for unlocked parameters in a profile session on a device leads to duplicate sessions.

[Jobs] 

- Fixed: In some cases, it was possible to send device commands via jobs or admin tasks to devices for which the job/admintask creator had no rights to execute the device commands.  

[License Service] 

- Fixed: UMS license was already displayed as expired on the day of the expiration date. 

[UMS common] 

- Fixed: Updating UMS with Azure Managed Instance database initially failed and needed manual database activation. 


=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Automation] 

- Added: Jobs are available in the Web App. 

[System]

- Added License-Management to the Network Section (System -> Licenses):
        It is now possible to manage UMS Licenses and Devices Packs in the UMS Web App, as well as the Automatic Deployment.
        Additionally, it is now possible to check and export the main UMS ID, to streamline the license process.

[User Management] 

- Added: It is now possible to manage permissions for object directories, including devices, profiles, priority profiles, CICs, files and jobs. 

=============================================================================
Resolved issues:
=============================================================================

[Configuration] 

- Changed: Display names are shown instead of numeric values for special cases in slider parameters.
- Fixed: The profile export from the Web App could fail, when the browser window was in low resolution. 
- Fixed: Starting "Edit Configuration" was not possible using the context menu. 
- Fixed: Profile was imported to the recycle bin when the parent folder was in the Recycle bin. 
- Fixed: Profile creation dialogs were not responsive.

[Devices] 

- Changed: The online state check for OS12 devices is no longer done via UMS call. 
- Changed: A new configsettings key, MAX_PARALLEL_DEVICE_ONLINE_CHECKS, has been introduced to restrict the number of parallel UMS calls for device online checks. 
- Fixed: Starting "Edit Configuration" was not possible using the context menu. 
- Fixed: IP addresses were not being sorted correctly. 

[Network/System]

- Changed: Renamed section from "Network" to "System" and separated into "Infrastructure" and "Licenses" 
- Fixed: The unsaved changes dialog in the Network Nickname field appeared and disappeared too quickly when leaving an unsaved change. 

[Search] 

- Changed: Users, that are in more than 50 (AD) groups, are not supported.
- Changed: After server-startup, the first login of an user, or after a nightly re-index run, it may take some time before the user can use the search.
- Fixed: Core components of the device- and permission indexing algorithm have been rewritten for greater reliability and efficiency.
- Fixed: Multiple Active Directory–related search issues.
- Fixed: Requests had too many parameters.

[Logging] 

- Fixed: The format for the Logtime column was incorrect. 

[Misc] 

- Updated: Angular version was updated to v20. Node version was updated to v22. 
- Changed: Background image was replaced with background color and accent colors were changed to improve contrast and address the accessibility requirements.
- Changed: Dropdown button behaviour for choosing to apply settings now or on reboot has changed. An additional click is added for the confirmation. 
- Fixed: An issue that caused users to be unexpectedly logged out. 
```

----

## 2025-09-23 - [12.09.110](Readme-12.09.110.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+


=============================================================================
New features:
=============================================================================

[Admin tasks] 
- Added: Admin task to export / delete OS12 logging messages. 

[DB commandline tools] 
- Added: Export of the UMS ID is now possible with a new command in the IGEL UMS Administrator command-line interface. 

[Devices] 
- Added: Advanced System Information section now shows the information whether a device is currently routed through a reverse-proxy connector. 
  
[IGEL Management Interface (IMI)] 
- Added: IMI / Device Details: the response now contains a new field connectedViaReverseProxy that indicates whether the device is currently routed through a reverse-proxy connector. 

[Installer (windows)] 
- Added: Option to manually search for a user during installation to run the services with.

[Unified Protocol] 
- Added: The CA Proxy Feature now supports a CA Label as defined in RFC 7030. 
- Tested: Compatibility with AWS ALB. 
- Added: New configuration option to support the encoding type of client certificates forwarded by AWS ALB. 

[Views]
- Added: New view criterion 'Connected via Reverse Proxy'.

[ums] 
- Added: Admin task to export/delete OS12 logging messages. 

=============================================================================
Resolved issues:
=============================================================================
 
[AD / LDAP integration] 
- Fixed: AD group membership stored in database could cause problems if an AD user creates a job. 

[Administrator application] 
- Changed: Misleading message when an external database is activated and no valid Enterprise license is present. 

[DB commandline tools] 
- Fixed: The import of Web Certificates via IGEL UMS Administrator command-line interface was no longer possible.  

[Device Service] 
- Fixed: Custom values for instances defined in profiles not applied to device.
- Fixed: OS12 configurations with template key HOSTNAME used device name instead of network name as value. Now OS12 uses the network name as OS11 does.      

[Views] 
- Fixed: Superfluous errors were logged during calculation of view results. 

[UMS common] 
- Fixed: Issue where ICG installation could fail if the UMS web port was set to something other than the default (8443). 



=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Devices]
- Added: Device connection via reverse proxy is now displayed in the device details.
- Added: Optional CA Label for CA Configuration


[Search]
- Added: Reverse Proxy Connection is now available for the search in the UMS Web App.


[Automation]
- Added: New Admin task: "Delete logging data (OS 12 and Web App)".


=============================================================================
Resolved issues:
=============================================================================

[Devices]
- Fixed: The icon in CA Proxy settings showed an incorrect state for the configuration and the uploaded keystore.
- Fixed: Devices could not be unassigned from a profile via the profile page.


[Search]
- Fixed: Message was delayed or not shown immediately when clicking the "Reindex all" button.
```

----

## 2025-08-26 - [12.09.100](Readme-12.09.100.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostgreSQL 11 – 15) 
Azure SQL Managed Instance

Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+

============================================================================= 
New features: 
============================================================================= 

[Administrator application]
- Added: UMS Admin CLI Commands
	- ums-license state
	- ums-license register -f=<path to .lic file>
	- ums-license deleteall

[Cloud IdP / SSO] 
- Added: Content Security Policy (CSP) to enhance browser security to protect against cross-site scripting (XSS).
- Added: Translations for Authorization failed message in UMS Console.

[Default Directory Rules] 
- Added: New default directory rule 'Connected via Reverse Proxy'.

[UMS common] 
- Updated: Apache Tomcat from version 10.1.41 to 10.1.43 
- Added: New feature to enable the UMS to act as a CA Proxy, allowing devices to request client certificates directly through UMS. These certificates will be signed by an external CA via the EST protocol. 

============================================================================= 
Resolved issues: 
============================================================================= 

[AD / LDAP integration]
- Fixed: AD logon support in an environment where the Domain Name System (DNS) cannot map to Key Distribution Centers (KDCs).

[Administrator application]
- Fixed: umsadmin-cli.sh now working.

[Cloud IdP / SSO] 
- Fixed: Effective Rights Dialog doesn't show Permissions for currently logged on AD/IDP user.
- Fixed: Support for external IdP role claims that may return either a single String or a List of Strings. 
  
[Console, common] 
- Fixed: Memento feature was not working, when the user logged out.

[IGEL Cloud Gateway (ICG)]
- Fixed: Input field in ICG installer no longer overflows the dialog window.

[Installer (linux)]
- Fixed: umsadmin-cli.sh now working.

[Jobs] 
- Fixed: Job Execution for OS12 device connected to an ICG in a distributed UMS environment. 

[UMS common] 
- Fixed: The profile settings for assigned objects could not be opened initially after starting the UMS Console.
- Fixed: Device list “Show unlicensed devices” displayed incorrect devices. 
- Fixed: Public Web port was not used for initial UMS ID sync if public address was set for existing servers.
- Fixed: Devices with low memory entered into an infinite boot loop if they got a firmware update.

[Unified Protocol] 
- Fixed: Job Execution for OS12 device connected to an ICG in a distributed UMS environment. 

[ums]
- Fixed: Superadmin could be attached to a group in administrative accounts UI.

============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Configuration Dialog]
- Changed: The modal dialogs are no longer closed and reopened on profile creation. The content of the dialogs is updated instead.
- Changed: Replaced badge with chip for adjustments to make it accessible via keyboard.

[Users]
- Added: Button to create a user was added to the Users tree toolbar.
- Added: Button to create a group was added to the Groups tree toolbar.
- Added: Button to create an Identity Provider Role was added to the IDP Roles tree toolbar. 

[Misc]
- Added: CSP Header Filter to WUMS-UI (security improvement)
- Updated: Angular was updated from v18 to v19 to include the latest security patches. 

=============================================================================
Resolved issues:
=============================================================================

[Apps]
- Fixed: Versions in app details card were not properly aligned.

[Devices]
- Changed: Due to recent implementation changes, the following actions for IGEL Managed Hypervisor Devices have been temporarily removed from the UI: Backup, Restore, Re-Image, and Wipe.
- Changed: The device details section has a single scroll bar that affects the entire height of the component.   
- Changed: The UI for the First Authentication Keys was improved.
- Changed: Global Permission for the Save Support Information workflow is now checked before UI is opened. 
- Fixed: Date-type fields in device attributes, accessed through the "Edit custom properties" button, 
  were previously all labeled as "Date input" instead of displaying their actual field names.
- Fixed: It was not possible to edit or create a device attribute of list type. 
- Fixed: Check for global permissions in Recycle bin was added.
- Fixed: The Save Support Information command for a device directory could be executed when the directory did not contain OS12 devices. 
- Fixed: After the deletion of a device the tree is now properly reloaded.
- Fixed: Added missing translations for scheduler commands.
- Fixed: Mass deployment key is now still properly focused after opening its details.
- Fixed: Assigned object tab information was not aligned. 
- Fixed: First Authentication Keys tab was not shown in the settings if user had no permission for device attributes.

[Configuration]
- Changed: The display name of a file is now shown in all places, instead of the technical name.
- Fixed: Incorrect message was displayed in the dialog for confirming the assignment of a device to a profile. 
- Fixed: Template-key assignment errors occasionally blocked profile assignment.

[Configuration Dialog]
- Fixed: Changes indicators in Device Configuration were shown for some cases when no changes were made.
- Fixed: Unnecessary parameter "Multiple images" was removed from the CIC screensaver (custom partition) use case.
- Fixed: Dependent parameters were not enabled when a template key was set for a parameter.

[Devices]
- Fixed: Broken "Save Support Information" workflow.

[Network]
- Changed: UI for Redirect URIs now recognizes http://hostname as valid input. 

[Search]
- Changed: Instead of a popup, now a clear message is presented on the top of the result-table.
- Fixed: Reindex messages were not always properly translated.
- Fixed: Users without permission could close the EPR Settings sidebar. 
- Fixed: Some columns broke the Search export.
- Fixed: Regression bug causing unauthorized access in AD user search results.

[Users]
- Fixed: Information about effective permissions was not updated on My User page without refreshing the page or logging out and logging in.
- Fixed: The order of displayed columns in Groups and Users overview was not consistent.
- Fixed: Breadcrumbs and links in User Management were not visually intuitive and accessible.

[Logging]
- Changed: Logging-UI was updated to utilize new components.
- Fixed: Origin field on logging table displayed "Webapp" instead of "Web App". 
- Fixed: Log entries could be added to the table without a message parameter. 

[Misc]
- Changed: All dialogs are now closable via "ESC".
- Changed: Expired license dates now display in red for quick identification.
- Changed: In all applicable dialogs the primary action button is now focused. 
- Changed: Added spinner for better login experience. 
- Fixed: Fixed an issue where the user was logged out (both at the UMS Web App and at the Legacy Console) if the refresh token (Web App) was expired.
- Fixed: Removed unnecessary calls for a faster login-experience.
- Fixed: Highlight style was overlapping with the next column for tables with sorting.
- Fixed: Checkbox column was not fixed for tables with fixed first text column.
```

----

## 2025-07-14 - [12.08.130](Readme-12.08.130.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostreSQL 11 – 15) 
Azure SQL Managed Instance

Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+

=============================================================================
Important Notice:
=============================================================================

With UMS 12.08.100, the login process has changed, which entails new requirements for your environment. 

Before upgrading to UMS 12.08.X please read the related Knowledge Base article:
UMS Login Requirements: https://kb.igel.com/en/universal-management-suite/current/ums-login-requirements

=============================================================================
New features:
=============================================================================

[Cloud IdP / SSO]
- Added: Discovery of Cloud IDPs use the configured default proxy

[Unified Protocol]
- Added: In some cases, for old devices (base_system ≤ 12.4.0) the Client Certificate renewal could fail. 
	A configuration to switch off the Client Certificate Expiration check to further manage the devices and start reenrollment was added.

=============================================================================
Resolved issues:
=============================================================================

[WebDAV]
- Fixed: Findings from penetration test commissioned to a 3rd Party.

[ums]
- Fixed: Findings from penetration test commissioned to a 3rd Party.

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Other]
- Added: If the Client Certificate Expiration check is switched off a warning dialog is added to highlight the potential security and compliance risk.

=============================================================================
Resolved issues:
=============================================================================

[Configuration Dialog]
- Fixed: Parameters of type parameterGroup could not be activated in Quick Setup mode.
- Changed: Initial checkbox to prefer Advanced Setup was changed to "Prefer Quick Setup (automatic session creation)" when creating an OS12 profile.

=============================================================================
=============================================================================
Including changes from UMS Version 12.08.120
=============================================================================
=============================================================================
IGEL Universal Management Suite
=============================================================================
Version 12.08.120
Release date: 30.06.2025

HTML version of this Readme is available at:  https://kb.igel.com/ums/releasenotes

=============================================================================
Important Notice:
=============================================================================

With UMS 12.08.100, the login process has changed, which entails new requirements for your environment. 

Before upgrading to UMS 12.08.X please read the related Knowledge Base article:
UMS Login Requirements: https://kb.igel.com/en/universal-management-suite/current/ums-login-requirements

=============================================================================
New features:
=============================================================================
 
[IMI, server] 
- Added: Direct authorization for IMI calls. 
- Added: Possibility to wrap results of IMI thinclients call with a 'results' tag. 

=============================================================================
Resolved issues:
=============================================================================

[Admin tasks] 
- Fixed: Monitor information was not included in view export to CSV by E-Mail. 

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
Resolved issues:
=============================================================================

[Configuration Dialog]
- Fixed: Usages of innerhtml assignments that could lead to XSS were removed.
```

----

## 2025-06-17 - [12.08.110](Readme-12.08.110.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostreSQL 11 – 15) 
Azure SQL Managed Instance

Browser:
Microsoft Edge 137.0.+
Mozilla Firefox 139.0.+
Google Chrome 137.0.+


=============================================================================
Important Notice:
=============================================================================

With UMS 12.08.100, the login process has changed, which entails new requirements for your environment. 

Before upgrading to UMS 12.08.X please read the related Knowledge Base article:
UMS Login Requirements: https://kb.igel.com/en/universal-management-suite/current/ums-login-requirements

=============================================================================
New features:
=============================================================================

[Installer (windows)] 
- Added: Additional information about new SSO functionality to the Windows installer. 

[UMS common] 
- Updated: Apache Tomcat from version 10.1.39 to 10.1.41 

=============================================================================
Resolved issues:
=============================================================================

[AD / LDAP integration] 
- Fixed: AD login could fail when an UPN suffix was used for an AD user and with that the logon with user@domain name was not possible. 

[Cloud IdP / SSO] 
- Fixed: UMS console login with hostname (without domain) no longer worked.  
- Fixed: Allow FQDN with uppercases. 
- Changed: Integrate umsstarter into RMClient.exe (updating installer and protocol registration) to eliminate the separate JAR. 

[Console, common] 
- Fixed: UMS Console only installations could run into a login/connect error if they were never connected to the UMS server. 
- Fixed: The use of a hostname to connect to the console was not possible.

[Devices] 
- Fixed: Timeout issues while saving settings of a device. 

[Installer (linux)]
- Fixed: Installer could not register mimetype for console login when package desktop-file-utils was missing on some Linux Systems.
- Fixed: Linux installation took a very long time on some systems.
- Fixed: On Ubuntu 22.04 and 24.04 when UMS was installed as a non-root service, the error "Wrong password" was always shown.

[Server, common] 
- Fixed: OS 11 devices could not download assigned CICs. (OS 11 devices connected via ICG and OS 12 devices were not affected) 

[UMS common]
- Fixed: Null pointer exception when reading a configuration file.

[WebDAV] 
- Fixed: In Distributed UMS or HA environments, the WebDAV file synchronization failed. 

=============================================================================
# UMS Web App #
=============================================================================

=============================================================================
New features:
=============================================================================

[Misc]
- Added: Ability to add Redirect URIs to the installation, to be able to use these URIs for login.

============================================================================= 
Resolved issues: 
============================================================================= 

[Misc]
- Fixed: Login to the UMS Web App failed if the UMS Server is not listening on the default port (8443)
- Fixed: Removed unused dependency org.apache.httcomponents.client5:httpclient5:5.4.2
- Fixed: Igel-rest-libs version 12.8.2 was removed from the build. 
- Fixed: Several dialogs were wrongfully displayed in full width in Chromium-based browsers. 

[Users]
- Fixed: When a user is reassigned to a different group while logged in, the UI did not consistently reflect the change.


[Configuration]
- Fixed: Additional timeout issues while saving settings of a device.

[Search]
- Fixed: Permissions for a device-record were not properly calculated if the device was in bin on server-start and restored afterwards. 
- Fixed: Not all received changes were correctly flushed into the index. 
```

----

## 2025-05-27 - [12.08.100](Readme-12.08.100.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostreSQL 11 – 15) 
Azure SQL Managed Instance

=============================================================================
Known issues:
=============================================================================

[UMS common]
- Discovery of Cloud IDPs does not use the configured proxy.
- With a “console only” new installation, the login does not work because the rmconsole.truststore has not been created in the user directory.
	Workaround: A full installation creates the rmconsole.truststore, copy this trust store to the user directory or keep it there.

[Installer (linux)]
- Due to a bug in the password authentication process, the installation can currently only be completed using the 'root' user.
	This issue affects new installations only and does not impact update installations.

=============================================================================
New features:
=============================================================================

[App Proxy] 
- Added: Enabled proxy functionality for Distributed App Repository.

[UMS common] 
- Updated: Java JDK from version 17.0.13+11 to 17.0.15+6
- Updated: Apache Tomcat from version 10.1.34 to 10.1.39
- Added: Some indexes to improve performance. 
- Added: Support of single sign on via Cloud Identity Provider (Entra ID, Ping Identity, Okta) incl. MFA.
- Changed: Unified and centralized login for UMS Web App and UMS Console incl. single sign on within the different UMS applications.

[Unified Protocol] 
- Added: Support for Asset Inventory Tracker (AIT) for OS12 devices (base_system 12.6.1 or higher needed).

[ums] 
- Added: Additional umsadmin-cli shell script, that provides the same functionality as umsadmin-cli.bin on Linux machines, but without the QT dependency. It can be used whenever QT dependencies are not available or not wished, like on headless Linux machines or containers. 


============================================================================= 
Resolved issues: 
============================================================================= 

[AD / LDAP integration] 
- Fixed: When editing global permissions for an LDAP user, the username was not displayed in the Edit dialog. When the Edit dialog was saved in this state, the username was changed to empty, and the user was broken. 

[Administrator application] 
- Fixed: Restoring a database backup of an embedded Derby database failed sometimes.

[App Proxy] 
- Changed: Improved error handling for the Distributed App Repository.

[Unified Protocol] 
- Fixed: In specific scenarios no UTC time was used when the TC connection state was set to offline. 
- Fixed: If a big number of OS12 devices was connected to a single device-connector, the devices were shown as offline, but were still manageable.

[Devices]
- Fixed: Timeout-issues while saving settings of a device.

[IGEL Management Interface (IMI)] 
- Fixed: Requesting all devices via IGEL Management Interface (IMI) was very slow when the database contained a large number of devices.  

[UMS common] 
- Changed: Usage of counters for id generation in file transfer use cases.
- Fixed: App status timestamp in App Information was not correctly displayed. 
- Fixed: Automatic download of UMS license didn't work when proxy was configured. 
- Fixed: Last boot time was not updated if "Adjust Internal Name if network name has changed" is selected.

=============================================================================
# UMS WebApp #
=============================================================================

=============================================================================
New features:
=============================================================================

[Devices]
- Added: First-authentication keys can now be administrated in the UMS WebApp. (Devices -> settings sidebar -> First Authentication Keys)
- Added: Functionality to get Logfiles from a Device (OS12+ only) for Support via the Web App, including System Info (incl. ICG), Profiles and Apps.
         Command is now accessible from the command toolbar for devices and device directories.

[Configuration]
- Added: Quick Setup mode is now available for apps that support this feature.
- Added: "Explore Quick Start Configurations" button for users with completely empty Profiles, Priority-Profiles, or CIC trees.

[Configuration Dialog] 
- Added: Additional parameters are available in the CIC Configurator to enable screensaver with custom data partition for OS12 devices.

[Search]
- Added: Complete overhaul of the index functionality:
         Changes to devices are now reported to the index "on the fly" and will therefore be included in the search results "near live".
		 A complete re-index of all devices and permissions will now occur "once a day" (default) as a fallback - interval and time can be configured.
		 (Search -> settings sidebar -> Index Configuration)

[Users]
- Added: Local users and groups can now be managed in the UMS Web App.
- Added: "Change password" functionality is now available in the Web App.
- Added: Global permissions can now be managed in the UMS Web App.
- Added: Identity Provider (IDP) client configuration and IDP roles can now be managed in the UMS Web App.


=============================================================================
Resolved issues:
=============================================================================

[Configuration]
- Changed: Added File ID to the details section for easier identification.
- Fixed: Keep displaying the selected tree section after object drag & drop.
- Fixed: Incorrect icons displayed for OS11 profiles in the Recycle Bin
- Fixed: Profile duplication failure.
- Fixed: The paginator’s memento was not working correctly for all tabs in item details.
- Fixed: Device tree layout glitched when folder names were too long, causing folder entity counts to move out of view.
- Fixed: Incorrect tooltip displayed for the Create Profile/Master Profile button when the user lacked permission.
- Fixed: Incorrect tooltips displayed on the expand/collapse tree.
- Fixed: Scroll to selected profile did not always work in the profile list.
- Fixed: The header of some empty directory lists was not displayed.
- Fixed: Performance issues with the Recycle Bin.
- Fixed: Incorrect icons shown for devices and CICs in the Recycle Bin.
- Fixed: Restoring a file from recycle bin in the web-app could not be done, if the user had no 'write' - permission on the target folder. UMS console was not affected.

[Configuration Dialog]
- Changed: The navigation tree in the Profile Configurator that contains only one app is now expanded by default.
- Fixed: An error was thrown in App Selector for a device exported as profile that contained non-configurable apps.

[Devices]
- Changed: The "Save Support Information" command (without logfiles & configuration from devices) is now accessible from the main sidebar.
- Changed: Device directory command buttons on the toolbar are now grouped into dropdowns.
- Changed: Device command buttons on the toolbar are now grouped into dropdowns.
- Changed: Asset Information Tracking is now also enabled for OS 12+ devices.
- Changed: Added Manage Igel Hypervisor commands: Restore, Backup
- Changed: Capability to execute commands for all VMs simultaneously.
- Changed: Button to execute data refresh for all VMs.
- Fixed: Randomly closing shadowing connections for OS12 devices and OS11 ICG connections.
- Fixed: Performance issues during shadowing sessions.
- Fixed: Timeout-issues while saving settings of a device.
- Fixed: The Device Attributes table now scrolls to the selected item if it is not visible.
- Fixed: Added German translations for filter dropdowns and table values.
- Fixed: Performance issues with the Recycle Bin.
- Fixed: The "Show Keys" tooltip did not display the correct message when the user lacked write permissions.
- Fixed: Device monitor information was not displayed correctly.
- Fixed: Incorrect icons were shown for devices and CICs in the Recycle Bin.
- Fixed: Sometimes the scroll bar was not displayed in the assigned object dialog.

[Search]
- Changed: Deleted devices are now removed from the index immediately.
- Changed: Added Keyboard navigation for the search tree.
- Changed: Added "Onboarding user" column.
- Changed: Added "Logged user" column filter.
- Changed: Search results now update automatically when filter values change.
- Changed: The "Share Option" button has been renamed to "Sharing" (English).
- Changed: Option to trigger a manual re-index moved to settings. (Search -> settings sidebar -> Index Configuration)
           The trigger is now shielded with a permission against mis-use. (Write permission for Node: Server Network Settings)
- Fixed: Missing translations for scheduler commands.
- Fixed: "Last Logged in User" did not show the correct data.
- Fixed: Reset and Save buttons overlapped with the dropdown menu for selecting the time when scheduling re-indexing.
- Fixed: Sorting by the "Last logged in user," "App on Device reports error," and "Onboarded by" columns could cause the app to break.
- Fixed: Columns selected in the table were not preselected in the export.
- Fixed: "Any fields" was not working for "Last logging user."
- Fixed: The reindex window appeared multiple times.
- Fixed: Criteria of a saved search were not displayed correctly if the criterion option was not present in the database.

[Logging]
- Fixed: Added missing tooltips to settings.
- Fixed: Missing translations for scheduler commands.
- Fixed: Log entries could be added to the table without a message parameter.
 
[Network]
- Changed: Tooltips are now available for settings.
- Fixed: Users without permission could close the settings sidebar.
- Fixed: The settings sidebar was closing before an option was chosen in the confirmation dialog.
 
[Others]
- Changed: The heap size for Elastic has been set back to 1 GB.
```

----

## 2025-04-24 - [12.07.110](Readme-12.07.110.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostreSQL 11 – 15)
Azure SQL Managed Instance


============================================================================= 
Resolved issues: 
============================================================================= 

[UMS common]
- Fixed: Wake up command was not working properly in some cases.
- Fixed: Messages between UMS Servers were not processed.
- Fixed: In some cases, the UMS license was not evaluated correctly, which could result in issues such as being unable to log in to the UMS when using an external database.

[App Proxy]
- Fixed: SSL configuration for Distributed App Repository was not working out of the box.

[Device Service]
- Added: Additional debug log output for TC Connection States.


=============================================================================
# UMS WebApp #
=============================================================================

=============================================================================
Resolved issues:
=============================================================================

[Configuration] 
- Fixed: On the network page sometimes an error, related to duplicate keys, was displayed, rendering the page unusable.

[Devices] 
- Fixed: A bug was found impacting the Shadow-functionality for servers in certain time zones. 
         Secure Shadowing tokens — though properly generated and distributed — were consistently rejected during validation, as they appeared to fall outside their valid time window. 
		 
[Logging] 
- Fixed: The internal counter for unified logging misused the global counter. This change is important for large installations.
```

----

## 2025-03-06 - [12.07.100](Readme-12.07.100.txt)

```
=============================================================================
Supported environment:
=============================================================================
UMS Server:
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

UMS Client: 
Microsoft Windows 10 (64 bit) 	
Microsoft Windows 11 (64 bit) 			
Microsoft Windows Server 2016 (64 bit) 
Microsoft Windows Server 2019 (64 bit) 
Microsoft Windows Server 2022 (64 bit)
Microsoft Windows Server 2025 (64 bit)
Ubuntu 20.04 (64 bit)
Ubuntu 22.04 (64 bit)
Ubuntu 24.04 (64 bit)
Oracle Linux 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 7 (64 bit)
Red Hat Enterprise Linux (RHEL) 8 (64 bit)
Red Hat Enterprise Linux (RHEL) 9 (64 bit)
Amazon Linux 2

Backend database (DBMS):
Microsoft SQL Server 2016 (with Cluster Support)
Microsoft SQL Server 2017 (with Cluster Support)
Microsoft SQL Server 2019 (with Cluster Support)
Microsoft SQL Server 2022 (with Cluster Support)
Oracle 21c (with Cluster Support)
PostgreSQL 11 - 15
Apache Derby 10.9 - 10.14
Amazon Aurora PostgreSQL (Compatible with PostreSQL 11 – 15)
Azure SQL Managed Instance 


=============================================================================
New features:
=============================================================================

[UMS common] 
- Added: Support for Microsoft Windows Server 2025. 
- Updated: Java JDK from version 17.0.12+7 to 17.0.13+11 
- Updated: Apache Tomcat from version 10.1.28 to 10.1.34 

[Administrator application] 
- Added: Options for automatic download and manual registration of UMS license. (Settings -> UMS License) 
- Added: Option to UMS Administrator application to export UMS ID. (UMS Administrator application -> UMS ID Backup) 

[IGEL Cloud Gateway (ICG)] 
- Updated: End-user license agreement 

[Installer (linux)] 
- Added: Option to select a user during a new installation to run the UMS tomcat and other IGEL Services without root privileges. 

[Installer (windows)] 
- Added: Option to select a user during a new installation to run the UMS tomcat and other IGEL Services without system user privileges.

[Unified Protocol] 
- Added: Possibility to use the UMS as Identity Broker for OS12 devices. The devices can login via UMS to the company AD even if they are outside of the company network. (IGEL OS 12.6.1 or higher needed) 
 
[ums] 
- Added: New licensing model for UMS with different levels of feature sets. Please refer to the IGEL knowledge base for more information about the licensing levels and included features.

=============================================================================
Resolved issues:
=============================================================================

[Configuration Dialog] 
- Fixed: When changing the "Authentication type" setting on the Citrix StoreFront Login page in the profile configuration dialog the settings below were not correctly disabled. 

[Console, administration section] 
- Changed: The permission “first authentication” is not required any more to restart, update or remove the ICG server. The permission ”WebDAV access” is required to install and update the ICG. READ permission of Proxy Server, Cloud Gateway is required to install. WRITE permission of Server is required to install the ICG. 

[Device Service] 
- Fixed: Some parameters were lost when an app was removed from an OS12 profile. 
- Fixed: Parameters of deleted profiles were sent to the devices. 

[UMS common] 
- Fixed: The error 'no provider jakarta.mail' has been fixed for UMS under Ubuntu 20.04 or 22.04. 

[Unified Protocol] 
- Fixed: Update of device system information resulted in an SQL error if the data was too long. 

[ums] 
- Changed: Removed outdated certificate. 
- Fixed: User logins in the UMS Console and WebApp did block database connections for a brief time, leading to long login times.  


=============================================================================
# UMS WebApp #
=============================================================================

=============================================================================
New features:
=============================================================================

[UMS WebApp common] 
- Updated: Bundled Elasticsearch from version 7.17.7 to 7.17.27 and increased the used heap space from 1GB to 2GB
	   
[Apps] 
- Added: App Binary Repositories available in the Web App. 

[Configuration] 
- Added: CIC import and export functionality. 
- Added: Option to duplicate a Profile and a Priority Profile via a button in the profile details or with context menu directly on the profile card. 
- Added: Notifications and messages about the final deletion process. 
- Changed: Moved the button for CIC renaming to the action buttons toolbar. 

[Configuration Dialog] 
- Added: The file upload is now also possible in the CIC dialog. 
- Changed: Progress spinners have been added to the profile, device, and CIC configuration dialogs to provide visual feedback during loading times. 

[Devices] 
- Added: Recycle Bin for Devices is now available in the Web App. 
- Added: Support Information is now available in the Web App. 
- Added: Option to follow Default Directory Rules in Device Scan Dialog. 

[Misc] 
- Added: The feature-based licensing model is now available in the Web App. It includes Priority Profiles, Template Keys and Custom Device Attributes 

[Others] 
- Added: Link to Quick Start Configurations in the Help menu. 
- Added: License information in Info dialog. 


=============================================================================
Resolved issues:
=============================================================================

[Apps] 
- Added: Context menu for Apps list.  
- Fixed: Version deletion was not possible. 
- Fixed: When importing an App not via the App Portal, the "import by" field failed to display the user who performed the import. 
- Changed: Apps details toolbar is responsive. 

[Configuration] 
- Fixed: Newly created CIC was not automatically selected after creation. 
- Fixed: Wrong permissions were set in Profile/Priority Profile lists. 
- Fixed: Context menu options were enabled if there was no read permission for CICs. 
- Fixed: Sometimes files could not be loaded. 
- Fixed: It was not possible to select Detach "Now" or "On reboot" options when detaching an assigned object from a CIC. 
- Fixed: Wrong icon was shown for OS11 Profiles/Priority Profiles in "Move to recycle bin" dialog 
- Fixed: Incorrect icon displayed when moving profiles to recycle bin.  
- Fixed: Not assigned Profile incorrectly displayed the "Update Time" dialog when a file was assigned to it. 
- Fixed: When importing a profile not via the App Portal, the "import by" did not show the user who imported it. 
- Fixed: "Update time" dialog now appears when changing Apps in the App Selector or Use cases in the Use Case Selector dialogs. 
- Fixed: Users with write permission on files but not on folders could delete files but could not restore them from the Recycle Bin. 
- Changed: The Read-only label and icon in the "Edit configuration" dialog now have a warning color style. 
- Changed: The "Edit Properties" button for Profiles has been repositioned to Action buttons. 
- Changed: The Recycle Bin now sorts alphabetically, listing folders first, followed by devices. 

[Configuration Dialog] 
- Fixed: It was not possible to set Template Keys for instances in Registry. 

[Devices] 
- Added: Context menu for the Device list. 
- Added: Toggle to hide empty device system information entries. 
- Added: Delete license option to device deletion dialog. 
- Added: Logging for bulk command to security log. 
- Fixed: Device attribute list items could not be deleted. 
- Fixed: The "Assigned Devices" section of the Webapp was not updating properly when switching between different files. 
- Fixed: Wrong permission checked on Edit Configuration button. (UI only) 
- Fixed: Scrollbar was missing for small window-sizes in device details. 
- Fixed: In "Edit custom properties" dialog was wrong validation message for numeric input, visibility of focused element and width of input for comment. 
- Fixed: Long loading time for Assign Object windows. 
- Fixed: Device attribute sorting was not working correctly. 
- Fixed: Screen fitting issue within visible area before shadowing. 
- Fixed: Config_change flag for devices was sometimes not updated upon device changes. 
- Fixed: Device selection was not retained when refreshing the page or navigating between sections. 
- Fixed: Incorrect disabling of "Scan for devices" button. 
- Fixed: Assign dialog could not load objects when user lacked read CIC permission but device had assigned CIC(s). 
- Fixed: "Send settings", "Reboot" commands did not contain corresponding message in logging. 
- Changed: Used Tyrus instead of Jetty as client for shadowing. 
- Changed: The Read-only label and icon in the Edit configuration dialog now has a warning color style. 
- Changed: Previous scan settings are saved. 
- Changed: The "Rename" button for devices has been repositioned to the Action buttons. 
- Changed: The "Edit Properties" button for Profiles has been repositioned to the Action buttons. 
- Changed: The "Update Settings" dialog is now accessible via a button in the Action toolbar. 

[Settings] 
- Changed: EPR settings "Enable Priority Profile" update now takes effect immediately. 

[Search] 
- Added: New devices are now indexed immediately.
```

----

## 2025-01-16 - [12.06.120](Readme-12.06.120.txt)

```
=============================================================================
# UMS WebApp #
=============================================================================

=============================================================================
Resolved issues:
=============================================================================

[Devices]
- Changed: Improved logging for shadowing of devices.

[Configuration]
- Changed: Accelerated check of profile compatibility. This results
           in a faster assignment workflow.

[Search]
- Fixed: Devices missing in search result if permissions were granted
         through UMS groups.
```

## 2024-12-10 - [12.06.110](Readme-12.06.110.txt)

```
=============================================================================
New features:
=============================================================================

[App Proxy] 
- Added: Data is uploaded to App Binary Repositories immediately
         if the Repository configuration is changed or a new one is created.

[UMS common] 
- Added: OS11 devices get ICG addresses even if they are directly
         connected to the UMS.

============================================================================= 
Resolved issues: 
============================================================================= 

[App Proxy] 
- Fixed: URL of load balancer for Binary App Repository was not
         sent to the device.

[Device Connector] 
- Fixed: Logging of OS12 commands didn't work if web port was changed. 

[Device Service] 
- Fixed: Some parameters were not fully copied when a profile was
         copied in the WebApp.
- Fixed: URL of load balancer for Binary App Repository was not
         sent to the device.

[IGEL Cloud Gateway (ICG)] 
- Fixed: SSH-Key input field does not grow outside the dialog window. 

[UMS common] 
- Fixed: Devices didn't receive the license with the latest expiration
         date when several licenses for the device including unlimited
         licenses were registered in UMS.

============================================================================= 
# UMS WebApp # 
============================================================================= 

============================================================================= 
Resolved issues: 
============================================================================= 

[Apps] 
- Fixed: Manual update check sometimes did not work. 
- Fixed: "Search for updates"-button was not always displayed.

[Devices] 
- Fixed: Wrong permission checked for "Edit Configuration"-button. 
- Fixed: Files were not filtered by display name (quick assign
         control for "Profile contained files"-tab).
- Fixed: Installed Apps state was not correctly shown. 

[Configuration] 
- Fixed: User without rights could sometimes move profiles. 
- Fixed: Users could sometimes see entities in the Recycle Bin they
         should not have seen.
- Fixed: "Delete"-button on files was enabled for users that have
         denied Write permissions on the folder.
- Fixed: No logs when modifying profile/priority profile. 
- Fixed: It was not possible to move some items to the Recycle bin,
         regardless of permission.
- Fixed: It was possible to move directories to Recycle bin without
         Write permission.

[Configuration Dialog]
- Changed: The default printer parameter can now also be activated
           in a profile configuration and overwrite the device configuration.

[Logging] 
- Fixed: No logs were generated when modifying a profile / priority
         profile.
- Fixed: Log message indexing was broken for some fields. 

[Network] 
- Fixed: Tree keyboard navigation did not work. 

[Search] 
- Fixed: Search was not working after update on some installations.
- Fixed: Issue with search permissions when updating to a newer
         version.
- Fixed: Wrong icon was used for “Edit Search”-button. 
- Fixed: No French translation for search input field. 

[Others] 
- Changed: Optimized usage of database connections and transactions. 
```

## 2024-10-24 - [12.06.100](Readme-12.06.100.txt)

```
=============================================================================
New features:
=============================================================================

[Admin tasks] 
- Added: Administrative task for cleaning up expired licenses and
         / or license duplicates. (UMS Administration -> Global Configuration
         -> Administrative Tasks)

[IGEL Cloud Gateway (ICG)] 
- Added: Option to authenticate to ICG Server with SSH key for ICG
         install / uninstall / update / keystore update / restart.

[UMS common] 
- Updated: Apache Tomcat to Version 10.1.28 
- Added: Now a device license is only registered when it doesn't
         already exist.
- Updated: Spring Security to version 6.3.1 
- Updated: Spring to version 6.1.10. 
- Updated: Spring Boot to version 3.3.3 

[Unified Protocol] 
- Added: Support for OS12 Wake on LAN Proxies. 

[ums] 
- Added: Support of Red Hat Linux version 9.
- Added: Option to specify the delimiter when the results of a view
 .       are saved/sent by e-mail.
- Added: Support of Oracle DB version 21. 

============================================================================= 
Resolved issues: 
============================================================================= 

[AD / LDAP integration] 
- Fixed: In special cases the UMS Console did not respond when the
         Test of an AD configuration was done.

[Device Connector] 
- Fixed: ICG connected devices could not communicate with the UMS
         after a 30 day connection to the ICG without reconnect.
* Workaround: disconnect and connect the ICG 

[Device Service] 
- Fixed: Import of profile sometimes resulted in wrong configuration. 

[Files] 
- Fixed: File upload via Webapp did not support different data directory. 
  
[IGEL Cloud Gateway (ICG)] 
- Fixed: In some cases, the ICG was not reconnected after UMS/ICG restart. 
- Fixed: UMS console was frozen if ICG was disconnected, and several
          UMS servers were offline.
- Fixed: Devices were able to re-register via ICG after deletion. 

[IGEL Management Interface (IMI)] 
- Fixed: Creation of template keys and assignment of key values to
         devices and device directories via IGEL Management Interface (IMI)
         worked only for the superuser.

[UMS common] 
- Fixed: Wake up command was not working properly in some cases. 
- Fixed: Security Logging Data was missing for LDAP/AD Users
         (Information of user who performed action was missing).

============================================================================= 
# UMS WebApp # 
============================================================================= 
============================================================================= 
New features: 
============================================================================= 

[Configuration] 
- Added: Recycle Bin for Regular Profiles is now available in the Web App.
- Added: Recycle Bin for Priority Profiles is now available in the Web App.
- Added: Recycle Bin for CICs is now available in the Web App.
- Added: Recycle Bin for Files is now available in the Web App.
- Changed: All selected use cases are now shown in CIC details and cards.
- Added: Assigned CICs tab is shown.
- Added: Navigation to the assigned CIC from device and file.

[Configuration Dialog] 
- Added: File size is now shown in files properties in CIC dialog
         when available.

[Devices] 
- Added: Option to manage Device Attributes is now available in the
         Web App.
- Added: New Device property "Born on Date" (time of registration).

[Search] 
- Added: New filter related to the time of registration.

[Misc] 
- Added: Support for French language.
- Updated: Angular to Version 18.

============================================================================= 
Resolved issues: 
============================================================================= 

[Login] 
- Changed: Tooltips removed from Username and Password fields.
- Fixed: "Remember me" function did not save login data.

[Apps] 
- Changed: Apps can be searched by Display name.
- Fixed: The app was not imported properly if the app dependency
         version was empty.
- Fixed:  The first downloaded app did not appear in the apps list.

[Configuration] 
- Added: Tooltips for Create New Profile button and Set Default
         Version button.
- Fixed: The tooltip remained displayed on the "Clear All Filters"
         icon in Assigned Devices.
- Fixed: The edit file dialog was broken when opened from File details.
- Fixed: Items in the file root directory were counted even if the
         user had no Browse rights.
- Fixed: Assign file permissions were not handled properly in all cases.

[Configuration Dialog] 
- Changed: Removed the possibility to set template keys on special
           parameters with combined parameters set as dependency because it
           resulted in confusing behavior (e.g. Wi-Fi Domain and Location).
	       It is still possible to set template keys in Registry for such cases.

[Devices] 
- Added: Message if there are no assigned objects in Assigned Object tab.
- Changed: Shadowing works via Tyrus instead of Jetty.
- Changed: Previous scan settings are now saved.
- Fixed: The filter icons in the Assign Objects search did not work
         properly.
- Fixed: The "All selected" option in the Scan Dialog did not
         function correctly.
- Fixed: The number of devices handled was not correct after multiple
         scans.

[Logging] 
- Fixed: Filtering for Logtime "Between" did not work correctly.
- Fixed: File and CIC actions were logged even when logging was not
         enabled.

[Search] 
- Changed: The 'go to settings' button has been removed.
- Changed: The warning about stacking reindexing has been altered.
- Fixed: Value for broken comma was incorrect.
- Fixed: Case sensitivity did not work for any field.
- Fixed: Cost Center filter did not work correctly.
- Fixed: Content of the dialog when the "show terms" button was
         clicked was not displayed.
- Fixed: Wrong data was shown for the filter "within last"+"1"+"min".
- Fixed: Combo box values were not sorted alphabetically.
- Fixed: Export of the search result included all elements, not
 .       just the search results.
- Fixed: Filter "Version" did not function correctly.
- Fixed: Two or more device attributes with multiple selected items
         returned incorrect values.
- Fixed: Device attribute of the date type did not work correctly.
```

## 2024-08-27 - [12.05.130](Readme-12.05.130.txt)

```
=============================================================================
New features:
=============================================================================

[ums]
- Updated: Java JDK from version 17.0.11+9 to 17.0.12+7

======================================================
Resolved issues:
======================================================

[ums]
- Fixed: View results that were exported with an adminstrative task
         didn't contain any monitor information.

=============================================================================
# UMS WebApp #
=============================================================================
======================================================
Resolved issues:
======================================================

[WebApp]
- Fixed: Some App-Versions where not importable due to a mismatch
         of expected and provided values of dependend apps. (Full fix will
 .       be provided with UMS 12.06.100)
```