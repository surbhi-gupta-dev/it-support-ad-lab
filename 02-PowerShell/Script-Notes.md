# PowerShell Script Notes – Reset and Unlock AD User

## Script Name
Reset-And-Unlock-User.ps1

## Goal
Automate a common help-desk task by unlocking an Active Directory user account and resetting the password.

## What It Does
- Prompts for a username (SAMAccountName)
- Unlocks the account if it is locked
- Resets the user password
- Optionally forces a password change at next logon
- Verifies the account lockout status after changes

## Tools / Modules
- ActiveDirectory PowerShell module
- Commands used:
  - Get-ADUser
  - Unlock-ADAccount
  - Set-ADAccountPassword
  - Set-ADUser

## How to Run
Run PowerShell as Administrator on the Domain Controller (DC01), then execute the script:
- `.\Reset-And-Unlock-User.ps1`

## Screenshots
- `16-PowerShell-Reset-And-Unlock-Success.png`
- `17-ADUC-User-Unlocked-After-PowerShell.png`
