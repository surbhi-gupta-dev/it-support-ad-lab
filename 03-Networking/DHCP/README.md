# DHCP Server Configuration Lab

## Environment
- Domain Controller / DHCP Server: DC01 (192.168.10.10)
- Client Machine: LAB-CL01
- Domain: corp.local
- Network: 192.168.10.0/24

## Objective
Configure DHCP on Windows Server to automatically assign IP addresses and DNS settings to client machines.

## Tasks Completed
- Installed DHCP Server role on DC01
- Authorized DHCP server in Active Directory
- Created DHCP scope (192.168.10.100 – 192.168.10.200)
- Configured DHCP options:
  - DNS Server: 192.168.10.10
  - DNS Domain: corp.local
- Switched client from static IP to DHCP
- Verified automatic IP assignment using ipconfig /all

## Results
LAB-CL01 successfully received:
- IP Address from DHCP scope
- DNS Server (DC01)
- DNS suffix (corp.local)

This confirmed proper DHCP and DNS integration in the domain environment.

## Skills Demonstrated
- DHCP Server installation and authorization
- Scope creation and management
- Client IP automation
- DNS integration via DHCP
- Enterprise network configuration basics
