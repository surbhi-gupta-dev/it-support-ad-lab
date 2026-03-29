# File Server Setup & Shared Folder Configuration

## Objective
To configure a centralized file server and implement role-based access control using Active Directory security groups.

---

## Environment
- Server: LAB-FS01
- Domain: corp.local
- Shared Path: \\LAB-FS01\IT

---

## Folder Structure
A central directory was created on the file server:

C:\Shares\
├── IT  
├── HR  
├── Finance  
├── Sales  

---

## Configuration Steps

### 1. Folder Creation
- Created `C:\Shares` directory
- Created department-based folders (IT, HR, Finance, Sales)

---

### 2. Sharing Configuration
- Enabled **Advanced Sharing** on the IT folder
- Assigned share name: `IT`
- Removed default `Everyone` permission

---

### 3. Share Permissions
- Added security group:
  - `IT-Admins`
- Assigned:
  - Full Control

---

### 4. NTFS Permissions
- Configured Security settings on the IT folder
- Added:
  - `IT-Admins`
- Assigned:
  - Full Control

---

## Access Testing

### Authorized Access
- Logged in as `corp\it.user`
- Accessed shared folder:
  \\LAB-FS01\IT
- Successfully viewed and created files inside the directory

---

### Unauthorized Access
- Logged in as `corp\it.user`
- Attempted to access:
  \\LAB-FS01\HR
- Access was denied, confirming correct permission enforcement

---

## Result
The file server was successfully configured with secure, role-based access. Users were able to access only their designated department folders, ensuring proper access control.

---

## Screenshots
Screenshots are available in the `Screenshots` folder demonstrating:
- Folder structure
- Sharing configuration
- Permission settings
- Access validation