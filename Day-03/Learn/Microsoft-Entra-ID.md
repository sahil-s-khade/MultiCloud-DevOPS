 Microsoft Entra ID – Microsoft Entra id is a cloud based identity and access management                                           (IAM)   service provided by microsoft  

                                 - Microsoft Entra ID works like a digital security system for a company .  

 

 

 #It manages – Who can login? 

                      - Which application can user access ? 

                      - what Permission does a user have ? 

                      - Who is allowed to access company resources? 

 

 

# For example – suppose One company has 50 employee  

                        - 10 developers  

                        - 10 hr employee  

                        - 15 sales employee  

                        - 15 managers 

The company use Microsoft Entra ID to create employee accounts  and control access to company application  

For ex – Developers can access development applications while hr can access HR application 

 

IMP – Microsoft Entra ID was previously called Azure Active Directory (Azure AD) 

 

 

# Why Microsoft Entra ID is Used  

User Management – Create and manage employee accounts  

Authentication – Verify user identity during login  

Group management – Organise employee into groups   

Authorization – Control what user can access  

MFA – Add extra security during login  

SSO – Access Multiple Application with one sign-in  

Access control – Give or restrict permission  

External Access -  Allow clients and partners to access selected resources  

 

Real world ex – Developer joins company -----> Administrator Creates there account in Microsoft Entra ID -----> Gives them Access to required application ------> When developer leaves company ------> Administrator can disable their account  

 

 

 

#Where is Microsoft Entra ID is used -  

HR department – Employee onboarding  and off boarding  

IT department – Create users and manages access  

Development team – access development tools  

Finance Department – Access Finance applications  

Security team – Manage authentication and security policies  

Management – Access authorised company application  

 

 

Practical Example – Imagine you are in XYZ company as Developer  

HR sends your employee details to IT  

It creates your user account in Microsoft Entra ID  

It adds you to the developer groups   

You receive access to approved development tools  

MFA is configured to protect your account  

 

 

 

# What is USER in Microsoft Entra ID ? 

   - A user is a digital identity created for a person who needs to access an organization resources  

   - Every employee Who works in a company can have their own user account.  

 

#Types of user  

   Member – Internal user  / Company employee  

   Guest -  External user invited to collaborate / client or business partner  

 

IMP  - A guest account is generally used when an outside person needs limited access to company resources  

 

#Steps to create a new User in Microsoft Entra ID  

   1. Open Microsoft Entra Admin Center  

   2. Sign in with administrator account  

   3. Open Entra ID  

   4. Click Users  

   5. Click All Users  

   6. Click New User  

   7. select Create New user  

 

# Fill in the user details  

User Principle name -----> user email id  

Display name -----> user name  

Password ------> Auto generate password  

Account Enabled ------> yes  

Job title ----->user  job name  

Department -------> user department name  

 

Click next : Properties if available   

Click next : assignments if you want to assign groups  

Review the details  

Click create   

 

Important terms – UPN – User principle name  

                             Display name – name displays in the directory  

                             Password – Initial login credential  

 

 

#What is EXTERNAL USER? 

AN External user is a person outside an organisation who is given access to selected company resources  

 

Simple Explanation -  

  -  Suppose ABC company works with an external website development agency  

  - The agency developer needs access to a project application  

  -  Instead of creating a normal employee account for that person the company invite them as            guest 

 

#Steps for external user  

Open Microsoft Entra Admin Center  

GO to Entra ID  

Click Users  

Click All Users  

Select new user  

Select Invite External User  

 

#Fill in details  

Email -----> User email  

Display name -----> user name  

Invite message ----Welcome message  

 

Click review + Invite   

Click Invite   

 

 

#what is group in Microsoft Entra ID ? 

A group is a collection of users , devices or other supported identities that can be managed together 

 

In simple terms – Instead of giving permission to 20 employees individually an administrator can create one group and add those 20 employee to it  

-The administrator can then assign appropriate access to that group 

 

Example – Security group , Microsoft 365 group  

 

#steps to create group 

 

Open Microsoft Entra admin Center  

Open Entra ID  

Click Groups   

 Click All Groups  

Click New group  

 

#Fill in the group details 

Group type – Security  

Group name – Developers  

Group description – Frontend and Backend Team  

Membership – Assigned   

 

 

#What is Membership Type ?  

Assigned – Administrator manually adds members  

Dynamic user – Members are automatically added or removed based on defined user attributes and rules  

 

Find the members option  

Click No members selected or add members  

Search for user 

Select this user  

Click select  

Create the group  

Review the group details  

Click create  

 

 

# How to add  More Users to an Existing Groups  

Suppose you are an developer one another user joins the company  

You already have developers group  

Open Microsoft Entra Admin Center  

Go to Entra ID  

Click Groups  

Click All groups  

Search for developers  

Open the developer groups  

Click members  

Click + add members  

Search for those user  

Select user  

Click select   