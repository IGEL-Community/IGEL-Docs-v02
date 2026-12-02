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
