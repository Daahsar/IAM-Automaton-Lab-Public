# IAM Automaton Lab

A hands-on Microsoft Entra ID automation lab built with Microsoft Graph PowerShell. It shows how to provision an identity baseline as code, then layer on Conditional Access, RBAC, and PIM eligibility — the same patterns used in enterprise IAM operations.

> **Bring your own tenant.** Every tenant-specific value in this repo is a placeholder. You supply your own values at run time; nothing here points at a real tenant, and you should never commit your real tenant domain, admin UPNs, object IDs, or secrets. See [docs/privacy-and-sanitization.md](docs/privacy-and-sanitization.md).

## What this lab demonstrates

- **Phase 1 — Identity baseline as code:** declarative user and group definitions (JSON/CSV), bulk provisioning with Microsoft Graph PowerShell, and Temporary Access Pass (TAP) onboarding — no hardcoded or shared passwords.
- **Phase 2 — Access control & governance:** Conditional Access policy deployment (report-only first), JSON-driven custom RBAC roles, and rank-based PIM eligibility (Managers → Application Administrator eligible, Seniors → Reports Reader eligible, Juniors → none).

## Layout

```
Phase1/
  definitions/   users.json, groups.json, per-department UPN lists (CSV)
  scripts/       Connect-Graph.ps1, Generate-Users.ps1, Import-Users.ps1, Import-Groups.ps1
Phase2/
  RBAC/          role templates (JSON) + deploy-rbac.ps1
  ConditionalAccess/  Governance/  Monitoring/   (documentation)
scripts/         Assign-Rank.ps1, Set-RankPimEligibility.ps1, transform-directory.ps1
create-ca-policies.ps1   Conditional Access deployment (report-only, excludes your break-glass admin)
config/          lab.example.ps1 — copy, fill in YOUR values locally, never commit the filled copy
```

## Before you run anything

1. Create a test tenant of your own (for example a Microsoft 365 developer tenant) — never run lab automation in a production tenant.
2. Install Microsoft Graph PowerShell and sign in with an admin account in *your* tenant.
3. Set the two values the scripts need, locally only:
   - **Tenant domain** — pass it to `Import-Users.ps1 -TenantDomain "yourtenant.onmicrosoft.com"` (the committed default is the `contoso.onmicrosoft.com` placeholder).
   - **Break-glass admin UPN** — set the environment variable before running the CA script:
     ```powershell
     $env:LAB_ADMIN_UPN = "admin@yourtenant.onmicrosoft.com"
     ```
4. Enable the Temporary Access Pass policy in your tenant (Entra admin center → Authentication methods) so newly provisioned users can onboard.

## Run order

```powershell
# Phase 1
./Phase1/scripts/Connect-Graph.ps1
./Phase1/scripts/Generate-Users.ps1
./Phase1/scripts/Import-Groups.ps1
./Phase1/scripts/Import-Users.ps1 -TenantDomain "yourtenant.onmicrosoft.com"

# Phase 2
./scripts/Assign-Rank.ps1
./scripts/Set-RankPimEligibility.ps1
$env:LAB_ADMIN_UPN = "admin@yourtenant.onmicrosoft.com"
./create-ca-policies.ps1
```

## Safety notes

- Conditional Access policies in this lab deploy in **report-only** mode and exclude the break-glass admin you specify — verify that exclusion resolves to *your* admin before you ever switch a policy on.
- Provisioning generates a random password in memory only to satisfy Graph's account-creation requirement; users onboard with a one-time TAP and set their own credentials. If TAP issuance fails, the script stops rather than falling back to a shared password.
- This is a learning lab. Review every script before running it, and run it first in a tenant you can throw away.
