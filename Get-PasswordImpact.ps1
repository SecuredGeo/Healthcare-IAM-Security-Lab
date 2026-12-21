# Reconstructed read-only assessment; checks resultant policy per user.
Import-Module ActiveDirectory
$ErrorActionPreference = 'Stop'
$base = "OU=Evergreen Hospital,$((Get-ADDomain).DistinguishedName)"
$default = Get-ADDefaultDomainPasswordPolicy
Get-ADUser -Filter 'Enabled -eq $true -and PasswordNeverExpires -eq $true' -SearchBase $base -Properties PasswordLastSet,Department | ForEach-Object {
 $u = $_
 $policy = Get-ADUserResultantPasswordPolicy -Identity $u
 if (-not $policy) { $policy = $default }
 $expiry = $null
 $impact = 'Manual review'
 if ($policy.MaxPasswordAge -eq [timespan]::Zero) { $impact = 'Policy has no maximum age' }
 elseif ($u.PasswordLastSet) {
  $expiry = $u.PasswordLastSet + $policy.MaxPasswordAge
  $impact = if ($expiry -le (Get-Date)) {'Immediate expiration'} else {'No immediate expiration'}
 }
 [pscustomobject]@{Username=$u.SamAccountName;Department=$u.Department;PasswordLastSet=$u.PasswordLastSet;ProjectedExpiration=$expiry;Impact=$impact}
}
