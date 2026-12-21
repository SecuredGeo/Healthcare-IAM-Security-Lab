# Remediation register

All approvals are role-play simulations, not actual organizational approvals.

| Finding | Disposition | Status |
|---|---|---|
| Doctors share | Remove Everyone; preserve Doctors Modify; Nursing Read | Configuration verified; full access tests pending |
| Finance, HR, Nursing, Pharmacy shares | Investigate and obtain owner approval | Open |
| GG_Legacy_Nursing | Delete; active Nursing group retained (30 members verified) | Deleted |
| GG_Legacy_Pharmacy, GG_Legacy_Laboratory, GG_Legacy_Finance, GG_Legacy_HR, GG_Legacy_IT, GG_Old_VPN_Access, GG_Former_Contractors | Delete after simulated approval | Deleted |
| GG_Old_EMR_Access, GG_Temporary_Project | Retain for future business needs | Retained; owner assignment not verified |
| 15 employee password exemptions | Review effective policy and dependencies; obtain approval | Investigation complete; first notification drafted; no changes |

## Doctors folder — controlled access

The following evidence shows the draft outreach, permission changes and configuration checks. Full live SMB validation is pending.

#### Draft outreach to folder owner

![Draft outreach to folder owner](../screenshots/06-folder-owner-outreach.png)

#### Removing broad NTFS access

![Removing broad NTFS access](../screenshots/07-ntfs-remediation.png)

#### Restricting SMB share permissions

![Restricting SMB share permissions](../screenshots/08-smb-remediation.png)

#### AGDLP group nesting

![AGDLP group nesting](../screenshots/09-group-nesting.png)

#### Final NTFS permission configuration

![Final NTFS permission configuration](../screenshots/10-ntfs-validation.png)

#### Read-only effective access check

![Read-only effective access check](../screenshots/11-effective-access.png)

## Empty groups — investigation and deletion

The dependency checks were limited to the lab scope; they do not prove absence of all external dependencies. XML exports are attribute snapshots, not recovery backups.

#### Empty security group findings

![Empty security group findings](../screenshots/12-empty-group-audit.png)

#### Checking parent group memberships

![Checking parent group memberships](../screenshots/13-group-membership-check.png)

#### Checking resource dependencies

![Checking resource dependencies](../screenshots/14-dependency-check.png)

#### Identifying the group owner

![Identifying the group owner](../screenshots/15-owner-lookup.png)

#### Draft outreach to group owner

![Draft outreach to group owner](../screenshots/16-group-owner-outreach.png)

#### Previewing group deletion

![Previewing group deletion](../screenshots/17-group-deletion-preview.png)

#### Validating the first deletion

![Validating the first deletion](../screenshots/18-group-deletion-validation.png)

#### Previewing batch deletion

![Previewing batch deletion](../screenshots/19-batch-deletion-preview.png)

#### Two retained groups after remediation

![Two retained groups after remediation](../screenshots/20-retained-groups.png)

## Sample stakeholder notification (PE-001)
During our monthly IAM audit, we identified an employee account configured with a non-expiring password, contrary to our simulated hospital policy. We propose removing the exemption. Based on the current policy and password age, immediate expiration is not expected. Please confirm any application or automation dependencies and obtain manager approval before proceeding.


#### Draft password compliance notification

![Draft password compliance notification](../screenshots/25-password-owner-outreach.png)

## Next steps
Complete live SMB tests for authorized read/write, read-only and unauthorized identities; remediate remaining folders with owner approval; verify retained group ownership; complete password remediation after approvals and validate computed expiration; preserve before/after reports. Cloud MFA is future work.
