# IT Support & Active Directory Lab Project

## Overview
This project demonstrates hands-on experience with Active Directory administration, help-desk support workflows, and PowerShell automation.  
It is designed to reflect real-world entry-level IT and help-desk responsibilities rather than theoretical learning.

The lab was built using a Windows Server Domain Controller and focuses on user management, security groups, troubleshooting, and ticket-based IT support.

---

## Environment
- Windows Server (Domain Controller – DC01)
- Active Directory Domain: `corp.local`
- Virtualization: Hyper-V
- Tools Used:
  - Active Directory Users and Computers (ADUC)
  - Group Policy Management
  - PowerShell

---

## Project Structure
01-Active-Directory → Active Directory setup, OUs, users, groups (Completed)
02-PowerShell → Help-desk automation scripts (Completed)
03-Networking → Networking fundamentals (Planned)
04-Linux-Basics → Linux command-line fundamentals (Planned)
05-Troubleshooting → General IT troubleshooting scenarios (Planned)
06-Ticket-Driven-IT-Support → Realistic help-desk tickets (Completed)
Screenshots → Evidence of completed tasks

---

## Active Directory Administration
- Installed and configured Active Directory Domain Services
- Created and promoted a Domain Controller (`corp.local`)
- Designed a scalable Organizational Unit (OU) structure
- Created department-based users and security groups
- Managed group membership following best practices

Documentation:
- `01-Active-Directory/AD-Setup.md`
- `01-Active-Directory/OU-Design.md`
- `01-Active-Directory/Users-and-Groups.md`

---

## Ticket-Driven IT Support (Real Scenarios)

### Ticket 001 – Account Lockout & Password Reset
- Diagnosed account lockout caused by domain lockout policy
- Unlocked the user account and reset the password
- Verified resolution in Active Directory

File:
- `06-Ticket-Driven-IT-Support/Ticket-001-Password-Reset.md`

---

### Ticket 002 – User Access Issue (Group Membership)
- User was able to log in but could not access required resources
- Identified missing security group membership
- Resolved the issue by adding the user to the correct group

File:
- `06-Ticket-Driven-IT-Support/Ticket-002-Group-Membership-Issue.md`

---

## PowerShell Automation
Automated common help-desk tasks to improve efficiency and reduce manual administrative effort.

### Script: Reset-And-Unlock-User.ps1
- Unlocks an Active Directory user account
- Resets the user password
- Optionally forces password change at next logon
- Verifies account status after execution

Files:
- `02-PowerShell/Reset-And-Unlock-User.ps1`
- `02-PowerShell/Script-Notes.md`

---

## Skills Demonstrated
- Active Directory administration
- Organizational Unit (OU) design
- User and security group management
- Account lockout troubleshooting
- Group-based access control
- PowerShell automation
- Help-desk ticket documentation
- Structured IT troubleshooting methodology

---

## Roadmap
Future updates will expand this lab with networking fundamentals, Linux basics, and additional troubleshooting scenarios to further simulate real-world IT environments.

---

## Notes
This project was created as a practical learning lab to simulate tasks commonly handled by entry-level IT and help-desk professionals in enterprise environments.