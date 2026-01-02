## Organizational Unit (OU) Design

Custom Organizational Units were created instead of using default Active Directory containers.

- Top-level OUs were created for users, computers, and groups to allow proper Group Policy management.
- Users are organized by department to simplify administration and access control.
- Computers are separated into workstations and servers to support device-based policies.
- Default containers were intentionally avoided because they do not support Group Policy linking.

This structure reflects common enterprise Active Directory best practices.