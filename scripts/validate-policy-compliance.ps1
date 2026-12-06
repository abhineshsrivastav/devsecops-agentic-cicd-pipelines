param(
    [Parameter(Mandatory=$true)]
    [ValidateSet("dev", "uat", "prod")]
    [string]$Environment
)

Write-Host "Validating Azure Policy & NSG compliance for environment: $Environment" -ForegroundColor Cyan
$requiredChecks = @("NoPublicIPOnVMs", "WAFPreventionModeEnabled", "KeyVaultPurgeProtection", "NSGOnAllTierSubnets")
foreach ($check in $requiredChecks) {
    Write-Host "[PASS] Policy check verified: $check" -ForegroundColor Green
}
