# Healthcare IAM Security Lab: auditing and remediating identity risk in Active Directory

A hands-on IAM project set in Evergreen Children's Hospital, a fictional healthcare environment. I built the
directory and file server, ran a security audit against it, and worked the findings the careful way:
**investigate, get approval, change, then verify**. It is three labs in one, all on the same environment.

**Active Directory · PowerShell · Identity Governance · Least Privilege**

> **Status: work in progress (learning lab).** Empty group cleanup is done apart from owner assignment on the two
> retained groups. One of five open folders is remediated (live access testing pending). All 15 password findings
> are investigated, with remediation pending. See [Results](#results-and-current-status).

> Independent lab using synthetic identities and records. The Varonis-style reports were generated with PowerShell,
> not the Varonis product. All stakeholder approvals were simulated.

| 100 employee identities | 9 departments | 30 initial findings |
| :---: | :---: | :---: |
| **8 empty groups deleted** | **1 folder remediated** | **15 password exemptions investigated** |

## Architecture

```mermaid
flowchart TD
    A[Windows Server: AD DS and file services] --> B[100 users across 9 departments]
    B --> C[Global departmental groups]
    C --> D[Domain local resource groups]
    D --> E[NTFS and SMB permissions]
    A --> F[PowerShell audit]
    E --> F
    F --> G[Three CSV reports]
    G --> H[Investigation and simulated approval]
    H --> I[Remediation and validation]
```

## The environment

I provisioned 100 employee identities, departmental OUs, 28 initial security groups and nine SMB shares.
**AGDLP** keeps departmental membership separate from resource permissions.

![Provisioning summary: 100 users, 28 security groups, 10 empty groups, 15 non-expiring passwords](screenshots/02-ad-provisioning.png)

Three PowerShell-generated reports then looked for empty groups, enabled users with non-expiring passwords and
folders with broad access. The baseline audit returned **30 findings**.

![Baseline audit: 10 empty groups, 15 non-expiring passwords, 5 open-access folders](screenshots/04-initial-audit.png)

## Lab 1: Open-access folder remediation

**Problem:** five departmental folders granted `Everyone` Modify/Change.

**What I did:** after simulated owner approval, I removed `Everyone` from **both** NTFS and SMB permissions on the
Doctors folder, kept Modify access for Doctors, and gave Nursing read-only access through a domain local group.

![Doctors folder NTFS permissions after remediation](screenshots/10-ntfs-validation.png)

## Lab 2: Empty security group cleanup

**Problem:** ten security groups had no members.

**What I did:** checked memberships and resource references, got simulated owner approval, exported group
attributes as audit evidence and previewed deletions with `-WhatIf`. I deleted eight groups and retained two for
future business needs.

![Only the two retained groups remain empty](screenshots/20-retained-groups.png)

## Lab 3: Password expiration investigation

**Problem:** 15 enabled accounts had passwords set to never expire.

**What I did:** reviewed the 42-day domain password policy, projected each expiration date and screened account
attributes before drafting stakeholder outreach. **No password settings were changed.**

![Projected expiration dates for the affected accounts](screenshots/23-password-impact.png)

## Results and current status

| Finding | Baseline | Outcome |
|---|---:|---|
| Empty groups | 10 | 8 deleted; 2 retained; ownership assignment not verified |
| Open-access folders | 5 | Doctors configuration remediated; 4 remain; live testing pending |
| Non-expiring passwords | 15 | All investigated; first outreach drafted; remediation pending |

Cloud synchronization was attempted but not completed. No hybrid authentication or MFA deployment is claimed.

## Full evidence

All 25 screenshots are in [`screenshots/`](screenshots), walked through in these two documents:

- [Implementation notes](docs/implementation.md): directory design, file shares, audit scope and password policy.
- [Remediation register](docs/remediation-register.md): stakeholder outreach, permission changes, deletion evidence
  and the password investigation.

## Repo layout

```
README.md
docs/          implementation notes and remediation register
scripts/       Invoke-IAMAudit.ps1, Get-PasswordImpact.ps1
screenshots/   25 numbered evidence screenshots
```

The [audit script](scripts/Invoke-IAMAudit.ps1) and [password impact script](scripts/Get-PasswordImpact.ps1) are
reconstructed read-only examples and have not been execution-tested.

## Known limitations

- Doctors folder access is verified by configuration and effective access, not by full live SMB tests.
- Empty group checks cover direct membership and lab resources only; they cannot rule out external dependencies.
- The open-access check reads share-root ACLs; it is not a recursive or complete effective-access audit.
- XML exports preserve audit evidence. They are not recoverable AD backups.

## Lessons learned

- Least privilege means checking both NTFS and SMB.
- An empty group can still have business dependencies.
- Password policy changes need an impact assessment and approval before implementation.

## Roadmap

Live SMB tests (read/write, read-only and unauthorized identities), owner approval and remediation for the other
four folders, owner verification for the retained groups, password remediation, and cloud MFA.
