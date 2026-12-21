# Reconstructed lab example; read-only against AD and ACLs.
param([string]$OutputRoot = 'C:\IAMReports')
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
$base = "OU=Evergreen Hospital,$((Get-ADDomain).DistinguishedName)"
$out = Join-Path $OutputRoot (Get-Date -Format 'yyyy-MM-dd_HHmmss')
New-Item -ItemType Directory -Path $out -Force | Out-Null
Get-ADGroup -Filter 'GroupCategory -eq "Security"' -SearchBase $base -Properties Members,ManagedBy |
 Where-Object { -not $_.Members } | Select-Object Name,ManagedBy,DistinguishedName |
 Export-Csv (Join-Path $out 'DRA_Empty_Groups.csv') -NoTypeInformation
Get-ADUser -Filter 'Enabled -eq $true -and PasswordNeverExpires -eq $true' -SearchBase $base -Properties PasswordLastSet,Department,PasswordNeverExpires |
 Select-Object Name,SamAccountName,Department,Enabled,PasswordNeverExpires,PasswordLastSet |
 Export-Csv (Join-Path $out 'DRA_Enabled Users with No Password Expiration.csv') -NoTypeInformation
$domainSid = (Get-ADDomain).DomainSID.Value
$broad = @('S-1-1-0','S-1-5-11',"$domainSid-513")
Get-SmbShare | Where-Object Name -like 'ECH_*' | ForEach-Object {
 $share = $_
 $rules = (Get-Acl -LiteralPath $share.Path).GetAccessRules($true,$true,[System.Security.Principal.SecurityIdentifier])
 foreach ($rule in $rules) {
  if ($rule.AccessControlType -eq 'Allow' -and $rule.IdentityReference.Value -in $broad) {
   [pscustomobject]@{Share=$share.Name;Path=$share.Path;SID=$rule.IdentityReference.Value;Rights=$rule.FileSystemRights}
  }
 }
} | Export-Csv (Join-Path $out 'DRA_Folders with Open Access.csv') -NoTypeInformation
Write-Host "Reports: $out"
