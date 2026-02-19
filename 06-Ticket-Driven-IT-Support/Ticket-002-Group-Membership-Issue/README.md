# Ticket 002 – User Access Issue (Group Membership)

## Ticket Information
- **Ticket ID:** 002
- **Category:** Access / Permissions
- **Priority:** Medium
- **Status:** Resolved

---

## User Details
- **Username:** fin.tanisha
- **Department:** Finance
- **Domain:** corp.local

---

## Issue Description
The user reported being able to log in successfully but was unable to access a finance-related resource.

---

## Symptoms Observed
- User authentication was successful
- Access to required resources was denied

---

## Investigation
The user account was reviewed in Active Directory.
It was identified that the user was not a member of the required Finance security group.

---

## Resolution Steps
1. Verified user group membership.
2. Added the user to the Finance-Users security group.
3. Confirmed group membership was updated successfully.

---

## Tools Used
- Active Directory Users and Computers (ADUC)

---

## Outcome
The user was able to access the required resources after being added to the correct security group.
