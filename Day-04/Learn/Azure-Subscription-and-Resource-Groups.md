# Day-04: Azure Subscription, Activity Log, IAM, Tags and Resource Groups

## 1. What is an Azure Subscription?

An Azure subscription is a logical container that allows users and organizations to access, create, manage and pay for Microsoft Azure cloud resources.

### Simple Explanation

Think of an Azure subscription as a billing and management boundary inside Microsoft Azure.

Whenever you create cloud resources such as:

- Virtual Machines
- Storage Accounts
- Virtual Networks
- Databases

These resources are associated with an Azure subscription.

### Why Do We Use Azure Subscription?

1. To create and manage Azure resources.
2. To manage cloud spending and billing.
3. To control access using permissions.
4. To monitor resource usage.
5. To organize resources.
6. To apply subscription-level policies and limits.

### Real-World Example

Suppose a company has three different environments:

- Development – Development and coding.
- Testing – Testing applications.
- Production – Running live applications.

The company can use separate subscriptions to organize workloads, manage budgets and control access.

---

## 2. What is Azure Subscription 1?

When you open the Azure Portal and search for Subscriptions, you may see a subscription named Azure Subscription 1.

Clicking it opens the subscription overview.

### Important Subscription Details

| Field | Description |
|---|---|
| Subscription Name | Name of the subscription |
| Subscription ID | Unique identifier of the subscription |
| Directory | Microsoft Entra tenant associated with the subscription |
| Status | Current subscription status |
| My Role | Your assigned Azure role |
| Plan | Subscription offer or plan |

### What is Contributor?

Contributor is an Azure RBAC role that generally allows users to create and manage Azure resources.

However, Contributor cannot grant other users access through Azure RBAC or assign roles.

---

## 3. What is Azure Activity Log?

Azure Activity Log is a feature that records events and activities that happen at the subscription level.

### Simple Explanation

Activity Log works like a history book for your Azure subscription.

It helps administrators understand:

- Who performed an activity?
- What activity was performed?
- When did it happen?
- Was the operation successful or failed?

### How to Open Activity Log

1. Open Azure Portal.
2. Search for Subscriptions.
3. Open Azure Subscription 1.
4. Click Activity Log in the left-side menu.
5. Explore available activity records.
6. Apply filters such as Time Range, Event Category, Resource, Operation Name and Status.

### Why Do We Use Activity Log?

- To monitor subscription activities.
- To investigate failed operations.
- To track resource creation and deletion.
- To identify administrative changes.
- To support auditing and troubleshooting.

---

## 4. What is Access Control (IAM)?

IAM stands for Identity and Access Management.

Access Control (IAM) is an Azure feature used to manage who can access Azure resources and what actions they are allowed to perform.

### Simple Explanation

IAM works like a permission system in an organization.

Examples:

- Administrator – Can manage resources and access according to assigned roles.
- Developer – Can create and manage resources if assigned Contributor permissions.
- Viewer – Can view resources but cannot make changes.

### Why Do We Use IAM?

1. To give permissions to users.
2. To restrict unauthorized access.
3. To manage user roles.
4. To protect cloud resources.
5. To follow the principle of least privilege.

---

## 5. What is Azure RBAC?

RBAC stands for Role-Based Access Control.

It is an authorization system used to manage access to Azure resources through role assignments.

### Important Azure RBAC Roles

| Role | Permissions |
|---|---|
| Owner | Full access, including assigning roles |
| Contributor | Create and manage resources, but cannot assign Azure RBAC roles |
| Reader | View resources but cannot make changes |
| User Access Administrator | Manage user access and role assignments |

### How to Open Access Control (IAM)

1. Open Azure Portal.
2. Search for Subscriptions.
3. Open Azure Subscription 1.
4. Click Access Control (IAM) in the left-side menu.
5. Explore Check Access.
6. Open Role Assignments.
7. Check which users have access and which roles they have.
8. Explore Add Role Assignment if your permissions allow it.

### How to Give a User Access

Example: Give a user named Rahul the Reader role.

1. Open Access Control (IAM).
2. Click Add.
3. Select Add Role Assignment.
4. Search for the Reader role.
5. Click Next.
6. Select User, group or service principal.
7. Click Select Members.
8. Search for Rahul.
9. Select Rahul.
10. Review and assign.

**Important:** Microsoft Entra ID manages identities, while Azure RBAC controls access to Azure resources.

---

## 6. What are Tags in Microsoft Azure?

Tags are key-value pairs used to organize, identify and manage Azure resources.

### Simple Explanation

Tags work like labels attached to cloud resources.

Suppose a company creates 100 Azure resources. It becomes difficult to identify which resources belong to which department.

Tags help organize them.

### Example

A company creates a Virtual Machine for its Development Team.

It can add the following tags:

| Key | Value |
|---|---|
| Department | Development |
| Environment | Testing |
| Owner | Sahil |
| Project | Website |
| CostCenter | CC101 |

### Why Do We Use Tags?

- To identify resources.
- To organize resources by department.
- To track ownership.
- To support cost analysis.
- To categorize environments and projects.

### How to Add Tags to a Subscription

1. Open Azure Portal.
2. Search for Subscriptions.
3. Open Azure Subscription 1.
4. Click Tags in the left-side menu.
5. Enter a Tag Name (Key).
6. Enter a Tag Value (Value).
7. Click Save.

---

## 7. What is a Resource Group in Azure?

A Resource Group is a logical container used to organize and manage related Azure resources.

### Simple Explanation

Think of a Resource Group as a folder on your computer.

You create one folder and keep related files inside it.

Similarly, in Azure you create one Resource Group and keep related cloud resources inside it.

### Real-World Example

Suppose ABC Company is developing a website.

The company needs:

- Virtual Machine
- Storage Account
- Virtual Network
- Database

Instead of managing these resources separately, the company creates a Resource Group named Website-Project-RG and places related resources inside it.

### Why Do We Use Resource Groups?

1. To organize related Azure resources.
2. To manage multiple resources together.
3. To control access to resources.
4. To monitor and manage resource costs.
5. To apply tags and policies.
6. To manage the lifecycle of related resources.

**Important:** Deleting a Resource Group also deletes the resources contained within it. Always check before deleting.

---

## 8. Steps to Create a Resource Group

1. Open Azure Portal.
2. Search for Subscriptions.
3. Open your Azure subscription.
4. Click Resource Groups in the left-side menu, or search for Resource Groups in the portal.
5. Click Create.
6. Enter the Resource Group details.
7. Select the appropriate subscription.
8. Enter the Resource Group name.
9. Select a Region.
10. Click Review + Create.
11. Azure validates the details.
12. Review the information.
13. Click Create.
14. Go back to Resource Groups.
15. Click Refresh.
16. Search for your Resource Group name.
17. Open the Resource Group.
18. Check its Overview page.

### Important Resource Group Terms

- Resource Group Name – Name used to identify the group.
- Subscription – Subscription under which the group is created.
- Region – Location where the Resource Group metadata is stored.
- Overview – Displays information about the Resource Group and its resources.

**Note:** The Resource Group's region does not force all resources inside it to use the same region.

---

## 9. Difference Between Microsoft Entra ID and Azure RBAC

| Microsoft Entra ID | Azure RBAC |
|---|---|
| Manages identities | Manages resource permissions |
| Handles authentication | Handles authorization |
| Creates and manages users | Assigns access roles |
| Manages groups | Controls what users can do with resources |

---

## 10. Important Interview Questions

**Q1. What is an Azure Subscription?**

An Azure Subscription is a logical container used to organize and manage Azure resources, billing and access.

**Q2. What is Azure Activity Log?**

It records subscription-level control-plane activities and helps administrators monitor changes and troubleshoot operations.

**Q3. What is IAM?**

IAM is used to manage who can access Azure resources and what actions they can perform.

**Q4. What is Azure RBAC?**

Azure Role-Based Access Control manages permissions through role assignments.

**Q5. What is the difference between Owner and Contributor?**

Owner can manage resources and assign access. Contributor can manage resources but cannot assign Azure RBAC roles.

**Q6. What are Azure Tags?**

Tags are key-value pairs used to organize and identify Azure resources.

**Q7. What is a Resource Group?**

A Resource Group is a logical container used to organize and manage related Azure resources.

**Q8. What happens when you delete a Resource Group?**

The Resource Group and its contained resources are deleted, so deletion must be handled carefully.

**Q9. What is the difference between Microsoft Entra ID and Azure RBAC?**

Microsoft Entra ID manages identities, while Azure RBAC manages permissions to Azure resources.

---

## 11. Day-04 Practical Learning

Today's practical topics:

1. Understanding Azure Subscriptions.
2. Exploring Azure Subscription 1.
3. Understanding Activity Log.
4. Exploring Access Control (IAM).
5. Understanding Azure RBAC roles.
6. Exploring subscription Tags.
7. Understanding Resource Groups.
8. Creating your own Resource Group.

---

## 12. Key Takeaway

Azure Subscription provides a boundary for resource management, billing and access.

Azure RBAC controls permissions, Activity Log tracks subscription activities, Tags organize resources, and Resource Groups help manage related resources together.