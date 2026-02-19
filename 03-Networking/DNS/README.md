# DNS Configuration Lab

## Environment
- Domain Controller: DC01 (192.168.10.10)
- Client Machine: LAB-CL01
- Domain: corp.local

## Objective
Configure DNS on Windows Server and verify name resolution between server and client machines in an Active Directory environment.

## Tasks Completed
- Verified DNS Server role on DC01
- Confirmed Forward Lookup Zone (corp.local)
- Created an A record for fileserver (192.168.10.50)
- Tested DNS resolution using nslookup from client
- Validated client-server connectivity

## Results
The DNS server successfully resolved internal hostnames using nslookup.  
fileserver.corp.local resolved correctly to 192.168.10.50, demonstrating proper DNS functionality.

Note: Ping to fileserver failed because no physical host existed at that IP, highlighting that DNS resolves names but does not create devices.

## Skills Demonstrated
- Windows Server DNS Administration
- Forward Lookup Zones
- A Record creation
- DNS testing using nslookup
- Basic network validation
