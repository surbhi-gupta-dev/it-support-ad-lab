# Network Drive Mapping

## Objective
To provide users with easy and consistent access to shared network resources by mapping a network drive.

---

## Environment
- Server: LAB-FS01
- Domain: corp.local
- Shared Path: \\LAB-FS01\IT
- User: corp\it.user

---

## Configuration Steps

### 1. Access File Explorer
- Logged in as `corp\it.user`
- Opened File Explorer
- Navigated to "This PC"

---

### 2. Map Network Drive
- Selected "Map Network Drive"
- Configured:
  - Drive Letter: Z:
  - Folder Path: \\LAB-FS01\IT
- Enabled:
  - Reconnect at sign-in

---

### 3. Verification
- Successfully mapped network drive as `Z:`
- Opened drive and accessed shared files
- Verified visibility of existing files and ability to create new files

---

## Access Validation

### Successful Access
- User accessed mapped drive (Z:)
- Confirmed read and write permissions

---

### Unauthorized Access Attempt
- Attempted to access restricted folder:
  \\LAB-FS01\HR
- Access was denied, confirming proper permission control

---

## Result
The network drive mapping provided a user-friendly way to access shared resources. Permissions were correctly enforced, ensuring users could only access authorized data.

---

## Screenshots
Screenshots are available in the `Screenshots` folder demonstrating:
- Drive mapping configuration
- Successful access
- Access denial validation