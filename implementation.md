# Implementation notes

## Directory design
Root: OU=Evergreen Hospital,DC=CHOADC1,DC=test. Child OUs: Departments, Security Groups (Department Groups, Resource Access Groups, Legacy Groups), Service Accounts, Privileged Accounts, Servers, Workstations, Disabled Accounts, Cloud Sync Pilot.

| Department | Users | Global group | Resource group |
|---|---:|---|---|
| Nursing | 30 | GG_Nursing | DL_Nursing_RW |
| Doctors | 20 | GG_Doctors | DL_Doctors_RW |
| Pharmacy | 10 | GG_Pharmacy | DL_Pharmacy_RW |
| Laboratory | 10 | GG_Laboratory | DL_Laboratory_RW |
| IT | 10 | GG_IT | DL_IT_RW |
| HR | 5 | GG_HR | DL_HR_RW |
| Finance | 5 | GG_Finance | DL_Finance_RW |
| Administration | 5 | GG_Admin | DL_Admin_RW |
| Patient Services | 5 | GG_PatientServices | DL_PatientServices_RW |

Each departmental global group was nested into its corresponding resource group. Department managers were assigned. Five users were moved into a cloud sync pilot OU and assigned an alternate UPN suffix; synchronization was not completed.

#### Active Directory console

![Active Directory console](../screenshots/01-ad-console.png)

#### Provisioning departmental identities

![Provisioning departmental identities](../screenshots/02-ad-provisioning.png)

## File services
Nine departmental folders under C:\HospitalData with ECH_ prefixed SMB shares. Administrators and SYSTEM have NTFS full control; departmental resource groups have Modify and SMB Change. Doctors, Finance, HR, Nursing and Pharmacy initially had Everyone Modify/Change. Doctors remediation removed Everyone from both layers and added DL_Doctors_RO containing GG_Nursing, with NTFS Read & Execute and SMB Read. Other four broad-access folders remain open.

#### Departmental SMB shares

![Departmental SMB shares](../screenshots/03-file-shares.png)

## Audit scope
Empty groups: direct membership only. Password findings: enabled users with PasswordNeverExpires. Open access: broad allow ACEs on departmental share roots; not a complete effective-access, recursive ACL, or SMB-only exposure audit. No real patient data used.

#### Baseline security audit

![Baseline security audit](../screenshots/04-initial-audit.png)

#### Open-access folder findings

![Open-access folder findings](../screenshots/05-folder-audit.png)

#### Empty security group findings

![Empty security group findings](../screenshots/12-empty-group-audit.png)

#### Non-expiring password findings

![Non-expiring password findings](../screenshots/21-password-audit.png)

## Password policy observed
42-day maximum age, 1-day minimum age, 7-character minimum length, history 24, complexity enabled, lockout threshold 0. No fine-grained policies returned. Short minimum length and disabled lockout were noted for separate review, not changed. All 15 affected users last set passwords December 18, 2026; projected expiration January 29, 2027. No SPNs or AdminCount values were returned for these users; these indicators alone do not prove account type or privilege.


#### Domain password policy

![Domain password policy](../screenshots/22-password-policy.png)

#### Projected password expiration

![Projected password expiration](../screenshots/23-password-impact.png)

#### Account attribute review

![Account attribute review](../screenshots/24-account-type-review.png)

