# IT Support & Enterprise Infrastructure Lab

## Overview
This project demonstrates hands-on experience with enterprise-level IT infrastructure, including Active Directory, DNS, DHCP, help-desk workflows, and PowerShell automation.

The lab simulates a real-world entry-level IT environment using a Windows Server Domain Controller and client machine. It focuses on identity management, network services, troubleshooting, and ticket-based support scenarios.

The goal of this project is to demonstrate practical, job-ready IT skills rather than theoretical knowledge.

---

## Environment
- Windows Server (Domain Controller – DC01)
- Active Directory Domain: `corp.local`
- Client Machine (LAB-CL01)
- Network: `192.168.10.0/24`
- Virtualization: Hyper-V
- Core Services Configured:
  - Active Directory Domain Services (AD DS)
  - DNS Server
  - DHCP Server

Tools Used:
- Active Directory Users and Computers (ADUC)
- DNS Manager
- DHCP Manager
- Group Policy Management
- PowerShell

---

## Project Structure

01-Active-Directory → Domain setup, OUs, users, groups (Completed)  
02-PowerShell → Help-desk automation scripts (Completed)  
03-Networking → DNS and DHCP configuration (Completed)  
04-Linux-Basics → Linux command-line fundamentals (Planned)  
05-Troubleshooting → IT troubleshooting scenarios (Planned)  
06-Ticket-Driven-IT-Support → Realistic help-desk tickets (Completed)

Each folder contains structured documentation and supporting screenshots.

---

## Active Directory Administration
- Installed and configured Active Directory Domain Services
- Promoted DC01 as Domain Controller for `corp.local`
- Designed scalable Organizational Unit (OU) structure
- Created department-based users and security groups
- Managed group membership following best practices

Documentation:
- `01-Active-Directory/AD-Setup.md`
- `01-Active-Directory/OU-Design.md`
- `01-Active-Directory/Users-and-Groups.md`

---

## DNS Server Configuration
- Verified Forward Lookup Zone (`corp.local`)
- Created A records for internal resources
- Tested name resolution using `nslookup`
- Validated client-server DNS communication

Documentation:
- `03-Networking/DNS/README.md`

---

## DHCP Server Configuration
- Installed and authorized DHCP Server
- Created DHCP scope (192.168.10.100 – 192.168.10.200)
- Configured DNS server and domain options
- Converted client from static IP to automatic IP assignment
- Verified successful lease using `ipconfig /all`

Documentation:
- `03-Networking/DHCP/README.md`

---

## Ticket-Driven IT Support (Real Scenarios)

### Ticket 001 – Account Lockout & Password Reset
- Diagnosed account lockout caused by domain lockout policy
- Unlocked user account and reset password
- Verified resolution in Active Directory

File:
- `06-Ticket-Driven-IT-Support/Ticket-001-Password-Reset.md`

---

### Ticket 002 – User Access Issue (Group Membership)
- User could log in but lacked resource access
- Identified missing security group membership
- Added user to correct group and verified access

File:
- `06-Ticket-Driven-IT-Support/Ticket-002-Group-Membership-Issue.md`

---

## PowerShell Automation

### Script: Reset-And-Unlock-User.ps1
- Unlocks Active Directory user accounts
- Resets passwords
- Forces password change at next logon
- Verifies account status post-execution

Files:
- `02-PowerShell/Reset-And-Unlock-User.ps1`
- `02-PowerShell/Script-Notes.md`

---

## Skills Demonstrated
- Active Directory administration
- DNS configuration and name resolution
- DHCP configuration and IP automation
- Organizational Unit (OU) design
- User and security group management
- Account lockout troubleshooting
- Group-based access control
- PowerShell automation
- Help-desk ticket documentation
- Structured IT troubleshooting methodology
- Enterprise network service integration

---

## Roadmap
Future updates will include:
- Group Policy security configurations
- File server and shared folder permissions
- Advanced troubleshooting scenarios
- Linux system administration fundamentals

---

## Notes
This lab project was created to simulate real-world tasks handled by entry-level IT Support and Help Desk professionals in enterprise environments. It is continuously updated to reflect practical skill development.
