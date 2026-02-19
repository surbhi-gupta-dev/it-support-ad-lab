<# 
Reset-And-Unlock-User.ps1
Purpose: Help-desk automation to unlock an AD account and reset the password.
Run as: Domain Admin (or an account with permission to reset/unlock users)
#>

# Safety: Stop on errors
$ErrorActionPreference = "Stop"

Write-Host "=== AD Help Desk: Reset Password + Unlock Account ===" -ForegroundColor Cyan

# 1) Ask for the username (SAMAccountName) e.g., hr.amit, it.support, fin.tanisha
$username = Read-Host "Enter the AD username (SAMAccountName) (example: hr.amit)"

if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "Username cannot be empty. Exiting..." -ForegroundColor Yellow
    exit 1
}

# 2) Ask for a new password (hidden)
$newPasswordSecure = Read-Host "Enter the NEW password" -AsSecureString

# 3) Load the ActiveDirectory module
Import-Module ActiveDirectory

# 4) Find the user to confirm it exists
try {
    $user = Get-ADUser -Identity $username -Properties LockedOut, Enabled, PasswordLastSet
} catch {
    Write-Host "User '$username' was not found in Active Directory." -ForegroundColor Red
    Write-Host "Check the spelling and try again." -ForegroundColor Red
    exit 1
}

Write-Host "`nUser found: $($user.SamAccountName)" -ForegroundColor Green
Write-Host "Enabled: $($user.Enabled)"
Write-Host "LockedOut: $($user.LockedOut)"

# 5) Unlock the account if locked
if ($user.LockedOut -eq $true) {
    Unlock-ADAccount -Identity $username
    Write-Host "Account unlocked successfully." -ForegroundColor Green
} else {
    Write-Host "Account is not locked. (No unlock needed.)" -ForegroundColor Gray
}

# 6) Reset password
Set-ADAccountPassword -Identity $username -Reset -NewPassword $newPasswordSecure
Write-Host "Password reset successfully." -ForegroundColor Green

# 7) Optional: Force user to change password at next logon (useful in real orgs)
$forceChange = Read-Host "Force password change at next logon? (Y/N)"
if ($forceChange -match '^[Yy]$') {
    Set-ADUser -Identity $username -ChangePasswordAtLogon $true
    Write-Host "User will be required to change password at next logon." -ForegroundColor Green
} else {
    Write-Host "No forced password change applied." -ForegroundColor Gray
}

# 8) Re-check status
$userAfter = Get-ADUser -Identity $username -Properties LockedOut, PasswordLastSet
Write-Host "`n=== Verification ===" -ForegroundColor Cyan
Write-Host "LockedOut (after): $($userAfter.LockedOut)"
Write-Host "PasswordLastSet: $($userAfter.PasswordLastSet)"

Write-Host "`nDone." -ForegroundColor Cyan
