# Jamf Extension Attributes

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Computer extension attributes (EAs) for Jamf Pro: installed app versions, certificates, MDM and Jamf client state, security tools, Active Directory details and general system information.

## Before you run anything

- **Fill in the placeholders.** Values such as `https://yourInstance.jamfcloud.com`, `yourApiUser` or `yourApiPassword` stand in for your own server, accounts and credentials.
- **Keep credentials out of scripts.** Prefer Jamf Pro API Roles and Clients with only the privileges a script needs, and pass secrets as script parameters, environment variables or prompts rather than saving them in the file.
- **Test first.** Run against a test instance or a test Mac before production. Scripts marked *Destructive* delete data.

`.sh` files are the script body for a script-type EA: paste them into **Settings > Computer management > Extension attributes > New**. `.xml` files are EA exports you can import with **Upload**. Each one prints a single `<result>...</result>` line, which Jamf Pro stores at the next inventory update.

## Contents

<!-- CONTENTS:START -->
### [Apps](Apps)

Installed application versions.

| File | What it does |
|---|---|
| [`Python3_Installed_Version.sh`](Apps/Python3_Installed_Version.sh) | Report the installed Python 3 version |
| [`Python3_Version.xml`](Apps/Python3_Version.xml) | Importable EA: Python 3 version |
| [`Zoom_Version.sh`](Apps/Zoom_Version.sh) | Report the installed Zoom version |

### [Certificates](Certificates)

Keychain certificates.

| File | What it does |
|---|---|
| [`Check_For_Certificate.sh`](Certificates/Check_For_Certificate.sh) | Report a certificate found by common name |
| [`Check_For_Installed_Certificate.xml`](Certificates/Check_For_Installed_Certificate.xml) | Importable EA: certificate installed |
| [`Duplicate_Certificates.sh`](Certificates/Duplicate_Certificates.sh) | Report identical certificates (same SHA-256 fingerprint) |
| [`Expiring_Certificate.sh`](Certificates/Expiring_Certificate.sh) | Report a certificate's expiry date |

### [Jamf-MDM](Jamf-MDM)

MDM and Jamf client state.

| File | What it does |
|---|---|
| [`APNS_Push_Certificate_Topic.sh`](Jamf-MDM/APNS_Push_Certificate_Topic.sh) | Report the APNs topic of the MDM profile |
| [`APNS_Push_Certificate_Topic.xml`](Jamf-MDM/APNS_Push_Certificate_Topic.xml) | Importable EA: push certificate topic |
| [`Are_Devices_Communicating.sh`](Jamf-MDM/Are_Devices_Communicating.sh) | Check the last day's mdmclient log for "Unable to create MDM identity" |
| [`Jamf_Remote_Assist_GUID.xml`](Jamf-MDM/Jamf_Remote_Assist_GUID.xml) | Importable EA: Jamf Remote Assist GUID |
| [`Jamf_Remote_Assist_ID.xml`](Jamf-MDM/Jamf_Remote_Assist_ID.xml) | Importable EA: Jamf Remote Assist ID |
| [`Jamf_Server_URL.xml`](Jamf-MDM/Jamf_Server_URL.xml) | Importable EA: Jamf Pro server URL |
| [`MDM_Profile_Status_v2.0.xml`](Jamf-MDM/MDM_Profile_Status_v2.0.xml) | Importable EA: MDM profile status |
| [`PI108400_Evidence_Check.xml`](Jamf-MDM/PI108400_Evidence_Check.xml) | Importable EA: check the log for "Unable to create MDM identity" |

### [Security](Security)

Security tools and device state.

| File | What it does |
|---|---|
| [`Activation_Lock_Status.sh`](Security/Activation_Lock_Status.sh) | Report whether Activation Lock is on |
| [`Activation_Lock_Status.xml`](Security/Activation_Lock_Status.xml) | Importable EA: Activation Lock |
| [`CrowdStrike_Customer_ID.sh`](Security/CrowdStrike_Customer_ID.sh) | Report the CrowdStrike Falcon customer ID |
| [`CrowdStrike_Installed_And_Running.xml`](Security/CrowdStrike_Installed_And_Running.xml) | Importable EA: CrowdStrike Falcon installed and running |
| [`CrowdStrike_Installed_Version_Status.sh`](Security/CrowdStrike_Installed_Version_Status.sh) | Report the CrowdStrike Falcon version and status |
| [`Firewall_Status.sh`](Security/Firewall_Status.sh) | Report the Application Firewall state |
| [`Secure_Token_Users.sh`](Security/Secure_Token_Users.sh) | List local users with a Secure Token |
| [`Secure_Token_Users.xml`](Security/Secure_Token_Users.xml) | Importable EA: Secure Token users |

### [Strong-Certificate-Mapping](Strong-Certificate-Mapping)

Collect the AD computer SID for strong certificate mapping (SAN URI).

| File | What it does |
|---|---|
| [`AD_Computer_SID_Collection.sh`](Strong-Certificate-Mapping/AD_Computer_SID_Collection.sh) | Policy script: look up the computer's objectSid in AD and cache it |
| [`AD_Computer_SID_EA.sh`](Strong-Certificate-Mapping/AD_Computer_SID_EA.sh) | EA: report the cached computer SID |
| [`AD_SID_Smart_Groups.png`](Strong-Certificate-Mapping/AD_SID_Smart_Groups.png) | Example smart groups: AD-bound with and without a SID |

### [System-Info](System-Info)

General system information.

| File | What it does |
|---|---|
| [`AD_Distinguished_Name.sh`](System-Info/AD_Distinguished_Name.sh) | Report the computer's AD distinguished name |
| [`Check_For_File_Path.sh`](System-Info/Check_For_File_Path.sh) | Report which of a list of paths exist |
| [`Check_If_User_Directory_Exists.xml`](System-Info/Check_If_User_Directory_Exists.xml) | Importable EA: user home folder exists |
| [`Last_10_Reboots.sh`](System-Info/Last_10_Reboots.sh) | Report the last 10 reboots |
| [`Last_10_Reboots.xml`](System-Info/Last_10_Reboots.xml) | Importable EA: last 10 reboots |
| [`Last_User.xml`](System-Info/Last_User.xml) | Importable EA: last user to log in |
| [`Logged_In_User_Name.xml`](System-Info/Logged_In_User_Name.xml) | Importable EA: logged-in user name |
| [`Uptime.sh`](System-Info/Uptime.sh) | Report the boot time in Jamf Pro date format |
| [`Uptime.xml`](System-Info/Uptime.xml) | Importable EA: uptime |
<!-- CONTENTS:END -->

## License

[MIT](LICENSE). Provided as-is, without warranty. These are personal scripts, not official Jamf products.
