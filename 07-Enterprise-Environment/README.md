# Enterprise IT Support Lab – Phase 2

## Overview  
This phase of the enterprise IT lab focuses on building and managing a domain-based environment that simulates real-world help desk and system administration tasks.

The lab demonstrates practical implementation of Active Directory, file server configuration, access control, Group Policy, and troubleshooting scenarios. The objective is to develop job-ready skills through hands-on experience and real-world problem-solving.

---

## Environment Setup  

- Domain: `corp.local`  
- Domain Controller: LAB-DC01  
- File Server: LAB-FS01  
- Client Machine: LAB-CL02  
- Network: `192.168.10.0/24`  
- Virtualization: Hyper-V  

---

## Core Components  

### 1. Active Directory  
- Installed and configured Active Directory Domain Services (AD DS) on LAB-DC01  
- Designed Organizational Units (OUs) for departments:  
  - IT  
  - HR  
  - Finance  
  - Sales  
- Created domain users and security groups  
- Implemented group-based access control  

---

### 2. File Server & Access Control  
- Configured a centralized file server on LAB-FS01  
- Created department-based shared folders  
- Applied role-based access using security groups  
- Configured both share and NTFS permissions  
- Validated access:  
  - Authorized users → allowed  
  - Unauthorized users → denied  

---

### 3. Network Drive Mapping  
- Mapped shared folders as network drives for users  
- Configured persistent access using drive letters  
- Simplified user access to shared resources  

---

### 4. Group Policy (GPO)  
- Implemented centralized configuration using Group Policy  
- Created department-based wallpaper policies:  
  - IT users receive IT-specific wallpaper  
  - HR users receive HR-specific wallpaper  
- Used a shared Public folder for centralized resource access  
- Linked GPOs to specific Organizational Units  
- Verified policy application on client machines  

---

### 5. Troubleshooting Scenario  

#### Remote Desktop Access Issue  
- Encountered RDP login failure for a domain user (`corp\it.admin`)  
- Identified missing permissions for Remote Desktop access  
- Implemented a group-based solution:  
  - Created `RDP-Users` security group  
  - Added `IT-Admins` group to it  
  - Added `RDP-Users` to the local "Remote Desktop Users" group on LAB-CL02  
- Successfully validated remote login after configuration  

---

## Key Skills Demonstrated  

- Active Directory administration (users, groups, OUs)  
- File server configuration and access control  
- Role-based access control (RBAC)  
- Network drive mapping  
- Group Policy implementation and targeting  
- Troubleshooting and issue resolution  
- Understanding of enterprise IT workflows  

---

## Conclusion  

Phase 2 of this lab demonstrates the ability to configure and manage a domain-based enterprise IT environment, focusing on centralized control, user access management, and troubleshooting.

This project reflects practical experience aligned with entry-level IT support and help desk roles.