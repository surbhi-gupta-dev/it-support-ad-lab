# Group Policy Implementation

## Objective
To implement centralized configuration using Group Policy and apply user-specific settings based on Organizational Units (OUs).

---

## Environment
- Domain: corp.local
- Domain Controller: DC01
- File Server: LAB-FS01
- Shared Path: \\LAB-FS01\Public

---

## Public Resource Setup

A shared folder was created to store resources accessible by all users.

### Configuration
- Created folder: `C:\Shares\Public`
- Enabled sharing on the folder
- Assigned permissions:
  - `Domain Users` → Read access

This ensured all domain users could access shared resources such as wallpapers.

---

## Wallpaper Policy Configuration

### Objective
To apply different desktop wallpapers based on user departments using Group Policy.

---

### GPOs Created
- `IT-Wallpaper`
- `HR-Wallpaper`

---

### Configuration Steps
Each GPO was configured using:

User Configuration → Administrative Templates → Desktop → Desktop

- Enabled **Desktop Wallpaper**
- Set path:
  - IT: `\\LAB-FS01\Public\IT.jpg`
  - HR: `\\LAB-FS01\Public\HR.jpg`

---

### GPO Linking
- `IT-Wallpaper` → Linked to IT OU
- `HR-Wallpaper` → Linked to HR OU

---

## Policy Application

On client machines:
- Ran command:
  gpupdate /force

- Logged in as different users:
  - `corp\it.user`
  - `corp\hr.user`

---

## Result

- IT users received the IT-specific wallpaper
- HR users received the HR-specific wallpaper
- Policies were applied automatically based on OU membership

This demonstrated successful centralized management using Group Policy.

---

## Key Learning

- Group Policy allows centralized control of user environments
- Policies can be targeted using Organizational Units
- Shared network resources can be used for consistent configuration
- Proper folder permissions are required for GPO to function correctly

---

## Screenshots

Screenshots are available in the `Screenshots` folder demonstrating:
- Public folder configuration
- Wallpaper files
- GPO creation and configuration
- GPO linking
- Policy application and results