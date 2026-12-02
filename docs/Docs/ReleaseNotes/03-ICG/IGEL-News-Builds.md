# IGEL News: ICG

**NOTE:**

----

## 2026-11-27 - [12.15.110](Readme-12.15.110.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.15.110
Release date: 27.11.2026
=============================================================================
Supported environment:
=============================================================================

Debian 13
Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Oracle Linux 8
Oracle Linux 7
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12
Amazon Linux v2

=============================================================================
New features:
=============================================================================

Updated: Azul Zulu JRE from version 21.0.12.1+1 to 21.0.13.1+2
```

----

## 2026-11-16 - [12.15.100](Readme-12.15.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.15.100
Release date: 16.11.2026
=============================================================================
Supported environment:
=============================================================================

Debian 13
Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Oracle Linux 8
Oracle Linux 7
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12
Amazon Linux v2

=============================================================================
New features:
=============================================================================

Updated: Azul Zulu JRE from version 21.0.12+8 to 21.0.12.1+1

Changed: Qualify HTTP 401 on device connects with WWW-Authenticate reason,
         so that a device can distinguish "you are no longer registered here"
		 from "I cannot authenticate you right now" and avoid unintended release
		 of UMS information.
```

----

## 2026-09-09 - [12.14.100](Readme-12.14.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.14.100
Release date: 09.09.2026	
=============================================================================
Supported environment:
=============================================================================

Debian 13
Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

=============================================================================
Important Information:
=============================================================================

- Removed: Ubuntu 20.04 from supported environments.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

=============================================================================
New features:
=============================================================================

Updated: Azul Zulu JRE from version 21.0.11+10 to 21.0.12+8
Updated: embedded Tomcat version from 11.0.22 to 11.0.24
Fixed: keystore_update script could lead to wrong entries in the application_prod.yml file
```

----

## 2026-07-31 - [12.13.100](Readme-12.13.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.13.100
Release date: 31.07.2026	
=============================================================================
Supported environment:
=============================================================================

Debian 13
Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

=============================================================================
Important Information:
=============================================================================

- Removed: Ubuntu 20.04 from supported environments.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

=============================================================================
New features:
=============================================================================

- Updated: Azul Zulu JRE from version 21.0.10+7 to 21.0.11+10
- Updated: Apache Tomcat from version 11.0.21 to 11.0.22
- Updated: kryo-shaded (4.0.3) to the new kyro library (5.6.2)
```

----

## 2026-06-10 - [12.12.100](Readme-12.12.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.12.100
Release date: 10.06.2026	
=============================================================================
Supported environment:
=============================================================================

Debian 13
Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Ubuntu 20.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

Regular support for Ubuntu 20.04 has expired. Starting with ICG 12.13.100 in Q3 2026, IGEL will no longer supports these operating systems.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en


=============================================================================
New features:
=============================================================================

- Updated: Spring Boot to version 4.0.5 (embedded tomcat 11.0.20)
- Updated: Azul Zulu JRE version 21.0.10+7 (minor update)
- Added: ICG supports Debian 13


=============================================================================
Resolved issues:
=============================================================================

- Fixed: Session was displayed as disconnected, although an active connection was present.
```

----

## 2026-03-31 - [12.11.100](Readme-12.11.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.11.100
Release date: 31.03.2026	
=============================================================================
Supported environment:
=============================================================================

Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Ubuntu 20.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

Regular support for Ubuntu 20.04 has expired. Starting with ICG 12.12.100 in Q3 2026, IGEL will no longer supports these operating systems.
	See also: https://kb.igel.com/en/igel-subscription-and-more/current/support-policies-for-connections-to-third-party-en

=============================================================================
New features:
=============================================================================

- Updated: Spring Boot to version 3.5.10 (embedded tomcat 10.1.50)

- Updated: Azul Zulu JRE from version 21.0.8 to 21.0.10
```

----

## 2026-01-15 - [12.10.100](Readme-12.10.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.10.100
Release date: 15.01.2026	
=============================================================================
Supported environment:
=============================================================================

Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Ubuntu 20.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

======================================================
New features:
======================================================

[ICG Server]

- Updated: Azul Zulu JRE from version 17.0.15+6 to 21.0.8+9

- Updated: Spring Boot to version 3.5.6 (embedded tomcat 10.1.46)

- Added: Http security browser headers

======================================================
Resolved issues:
======================================================

[ICG Server]

- Fixed: Increased the allowed file size for ICG to 2GB
```

----

## 2025-08-26 - [12.09.100](Readme-12.09.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.09.100
Release date: 26.08.2025	
=============================================================================
Supported environment:
=============================================================================

Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Ubuntu 20.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

======================================================
New features:
======================================================

[ICG Server]

- Updated: Azul Zulu JRE from version 17.0.13+11 to 17.0.15+6

- Updated: Spring Boot to version 3.5.3 (embedded tomcat 10.1.42)

- Added: In some cases, for old devices (base_system ≤ 12.4.0) the Client Certificate renewal could fail. 
	A configuration to switch off the Client Certificate Expiration check to further manage the devices and start reenrollment was added.
```

----

## 2025-06-17 - [12.08.110](Readme-12.08.110.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.08.110
Release date: 17.06.2025	
=============================================================================
Supported environment:
=============================================================================

Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Ubuntu 20.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

======================================================
New features:
======================================================

[ICG Server]
- Updated: Tomcat version to 10.1.41
```

----

## 2025-03-06 - [12.07.100](Readme-12.07.100.txt)

```
=============================================================================
IGEL Cloud Gateway (ICG)
=============================================================================
Version 12.07.100
Release date: 06.03.2025	
=============================================================================
Supported environment:
=============================================================================

Debian 12
Debian 11
Ubuntu 24.04
Ubuntu 22.04
Ubuntu 20.04
Oracle Linux 8
Oracle Linux 7 
Red Hat Enterprise Linux (RHEL) 9
Red Hat Enterprise Linux (RHEL) 8
Red Hat Enterprise Linux (RHEL) 7
SUSE Enterprise Server 15
SUSE Enterprise Server 12	
Amazon Linux v2

======================================================
New features:
======================================================

[ICG Server]

- Updated: Azul Zulu JRE from version 17.0.12+7 to 17.0.13+11

- Updated: Spring Boot to version 3.4.1 (embedded tomcat 10.1.34)

[ICG Installer]

- Updated: End-user license agreement 
```

----

## 2024-10-23 - [12.06.100](Readme-12.06.100.txt)

```
======================================================
New features:
======================================================

[ICG Server]

- Added: Support for Red Hat Enterprise Linux (RHEL) 9

- Updated: Azul Zulu JRE from version 17.0.11+9 to 17.0.12+7

- Updated: Spring Boot to version 3.3.3 (embedded tomcat 10.1.28)
```

## 2024-08-27 - [12.05.120](Readme-12.05.120.txt)

```
======================================================
New features:
======================================================

[ICG Server]
- Updated: Azul Zulu JRE from version 17.0.11+9 to 17.0.12+7
```

## 2024-08-07 - [12.05.110](Readme-12.05.110.txt)

```
======================================================
New features:
======================================================

[ICG Server]

- Updated: Spring Boot to version 3.2.8 (embedded tomcat 10.1.26)
```

## 2024-07-15 - [12.05.100](Readme-12.05.100.txt)

```
=====================================================
New features:
======================================================

[ICG Server]

- Added: Support for Ubuntu 24.04

- Updated: Spring Boot to version 3.2.6 (embedded tomcat 10.1.24)

- Updated: Azul Zulu JRE from version 17.0.10.7+1 to 17.0.11+9

======================================================
Resolved issues:
======================================================

[ICG Installer]

- Fixed: The key password is now updated when the keystore_update
         script is executed locally
```