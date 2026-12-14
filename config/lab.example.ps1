# Example lab configuration — placeholders only.
# Copy this file to lab.local.ps1, fill in YOUR OWN tenant's values there,
# and never commit the filled copy (lab.local.ps1 is gitignored).

# Your tenant's default domain, e.g. "yourtenant.onmicrosoft.com"
$TenantDomain = "contoso.onmicrosoft.com"

# Your break-glass / lab admin UPN in YOUR tenant.
# The Conditional Access script reads this from the environment instead:
#   $env:LAB_ADMIN_UPN = "admin@contoso.onmicrosoft.com"
$AdminUpn = "admin@contoso.onmicrosoft.com"

# Display name of the operator account that directory-transform scripts must skip.
$OperatorDisplayName = "Operator Account"
