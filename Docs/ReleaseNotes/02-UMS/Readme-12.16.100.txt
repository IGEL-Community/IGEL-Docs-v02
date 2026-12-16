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

---

# Including changes from UMS 12.15.110

## IGEL Universal Management Suite

**Version 12.15.110**  
Release date: 27.11.2026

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

- Microsoft Edge 154.0+
- Mozilla Firefox 154.0+
- Google Chrome 155.0+

---

## Known issues and important information

After Reset to Factory Defaults by a non-imported AD user, the UI/tree is not automatically refreshed. The device may remain visible despite its changed state, and selecting it before refreshing the tree may trigger error messages.

---

## New features

### Installer (Linux)

- **Updated:** Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2

### Installer (Windows)

- **Updated:** Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2

---

## Resolved issues

### Device Connector

- **Fixed:** UMS repeatedly disconnected from and reconnected to ICG.

---

## UMS Web App

### Resolved issues

#### Devices

- **Fixed:** Issue where device cards incorrectly displayed an "Active Security Level false" badge.
