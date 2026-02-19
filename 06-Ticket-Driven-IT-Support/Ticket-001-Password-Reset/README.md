# Ticket 001 – Account Lockout & Password Reset

## Ticket Information
- **Ticket ID:** 001  
- **Category:** User Account Issue  
- **Priority:** Medium  
- **Status:** Resolved  

---

## User Details
- **Username:** hr.amit  
- **Department:** HR  
- **Domain:** corp.local  

---

## Issue Description
The user reported being unable to log in to their system after entering an incorrect password multiple times.

---

## Symptoms Observed
- User login attempts were failing
- System displayed account lockout behavior
- User could not authenticate to the domain

---

## Investigation
The user account was reviewed in **Active Directory Users and Computers**.  
The account was found to be **locked out** due to exceeding the domain account lockout threshold configured in Group Policy.

---

## Resolution Steps
1. Verified the account lockout status in Active Directory.
2. Unlocked the user account.
3. Reset the user password.
4. Confirmed that the account was active and no longer locked.

---

## Tools Used
- Active Directory Users and Computers (ADUC)
- Group Policy (Account Lockout Policy)

---

## Outcome
The user account was successfully unlocked and the password was reset.  
The user was able to log in successfully after the issue was resolved.

---

## Notes
This issue occurred due to multiple failed login attempts and was resolved following standard help-desk procedures.
