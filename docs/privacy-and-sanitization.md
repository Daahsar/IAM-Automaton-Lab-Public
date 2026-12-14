# Privacy & sanitization rules for this repo

This lab is published so anyone can follow along and build it in **their own** tenant. That only works if the repo contains the *method* and none of the operator's real environment.

## Never commit

- A real tenant domain (`*.onmicrosoft.com` or a verified custom domain) — use `contoso.onmicrosoft.com`
- A real user or admin UPN — use `admin@contoso.onmicrosoft.com`, `user1@domain.com`
- A real person's name in code, comments, fixtures, or skip-lists — pass operator identity in as a parameter
- Tenant, client (application), user, group, or role object IDs (GUIDs)
- Local machine paths that reveal a Windows username — use paths relative to the script
- Passwords, Temporary Access Pass values, client secrets, tokens, or `.env` files — real values live in environment variables or a local, gitignored config only
- Screenshots showing a tenant name, UPN, or ID without redaction

## How this repo enforces it

- Tenant domain is a script parameter (`-TenantDomain`), not a literal in the provisioning code
- The admin UPN is read from the `LAB_ADMIN_UPN` environment variable; the CA script throws if it is not set rather than falling back to a hardcoded account
- Sample user lists use the `contoso.onmicrosoft.com` placeholder domain
- `lab.local.ps1` and `.env` are gitignored; only `config/lab.example.ps1` (placeholders) is committed

## Pre-publish checklist

Search the whole repo before pushing, and confirm zero hits for: your tenant domain, your name, any real UPN, any GUID that came from your tenant, any local user-profile path, and the words `password =` / `secret` next to a real value. Then read the git history — sanitizing today's files does not remove values from earlier commits, so a repo that was ever public with real values should be replaced by a fresh repo, not just edited.
