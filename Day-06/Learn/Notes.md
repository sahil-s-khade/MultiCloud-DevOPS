# Day-06 – MultiCloud DevOps

## 1. Azure Resource Manager (ARM)

Azure Resource Manager is a management service used to create, update, manage and delete Azure resources.

ARM acts as a management layer between users and Azure resources.

**Example:** A company wants to create a virtual machine, storage account and virtual network. It can manage these resources through Azure Resource Manager.

### Main Functions

- Create resources.
- Update resources.
- Delete resources.
- Manage access and permissions.
- Deploy resources using templates.

## 2. What is an Azure Resource?

An Azure resource is an individual service or component created in Microsoft Azure.

### Examples

| Resource | Explanation |
|---|---|
| Virtual Machine | A cloud-based computer used to run applications. |
| Storage Account | Stores files, images, videos and backups. |
| Virtual Network (VNet) | Provides private network connectivity between Azure resources. |
| SQL Database | Stores and manages structured data. |
| App Service | Hosts web applications and APIs. |
| Key Vault | Securely stores secrets, passwords, certificates and encryption keys. |

## 3. Azure Resource Hierarchy

Azure uses a hierarchy to organize and manage resources.

**Hierarchy:**

Management Groups → Subscriptions → Resource Groups → Resources

### 3.1 Management Groups

A management group organizes multiple Azure subscriptions.

**Main purposes:**
- Organize subscriptions.
- Apply policies centrally.
- Manage access centrally.
- Maintain governance across an organization.

**Example:** A company has separate subscriptions for IT, HR and Finance departments.

### 3.2 Subscription

An Azure subscription is a logical boundary for billing, resource management and access control.

**Main purposes:**
- Manage billing.
- Track resource usage.
- Manage resources.
- Control quotas and access.

**Example:** A company creates a separate Azure subscription for its development department.

### 3.3 Resource Group

A resource group is a logical container that holds related Azure resources.

**Example:** An e-commerce project has one resource group containing:
- Virtual Machine
- SQL Database
- Storage Account
- Virtual Network

### 3.4 Resource

A resource is an individual Azure service created inside a subscription and organized within a resource group.

**Examples:** Virtual Machine, Storage Account and Database.

## 4. Why Do Companies Create Different Management Groups?

Companies create different management groups to organize subscriptions according to business requirements, security and governance.

### Examples

**Security Management Group**
- Security monitoring
- Security policies
- Firewall infrastructure
- Access restrictions

**Platform Management Group**
- Networking
- Shared services
- Infrastructure
- Platform resources

**Management Group**
- Azure policies
- RBAC
- Permissions
- Governance rules

### Why Separate Management Groups?

- Better organization.
- Centralized management.
- Different security requirements.
- Easier access control.
- Centralized policy management.

## 5. Why Do We Use Encryption?

Encryption is the process of converting readable data into an unreadable format to protect it from unauthorized access.

**Purpose:** To protect confidential information.

### Why Do Companies Use Encryption?

- Data protection.
- Customer privacy.
- Secure communication.
- Protection against unauthorized access.
- Compliance with security requirements.

## 6. RBAC – Role-Based Access Control

RBAC is an access control mechanism used to manage who can access resources and what actions they can perform.

**Purpose:** Give employees permissions according to their job responsibilities.

### Example

A company has three employees:

| Employee | Role | Permission |
|---|---|---|
| Rahul | Owner | Full access, including role assignments. |
| Priya | Contributor | Manage resources but cannot assign roles by default. |
| Amit | Reader | View resources only. |

### Common Azure Built-in Roles

**Owner**
- Full access to resources.
- Can assign roles and manage access.

**Contributor**
- Can create, update and delete resources.
- Cannot assign roles by default.

**Reader**
- Can view resources.
- Cannot modify resources.

**User Access Administrator**
- Can manage access and role assignments.

### Steps to Assign an RBAC Role

1. Open Azure Portal.
2. Select a virtual machine or another resource.
3. Open Access Control (IAM).
4. Click Add.
5. Select Add role assignment.
6. Choose Reader, Contributor or Owner.
7. Select a user, group or service principal.
8. Review and assign.

### Four RBAC Scopes

1. Management Group
2. Subscription
3. Resource Group
4. Individual Resource

**Important:**

- Microsoft Entra ID → Who are you?
- Azure RBAC → What can you do?

## 7. AWS Organizations

AWS Organizations is a service used to centrally manage multiple AWS accounts.

It helps companies organize accounts, manage billing and apply organization-wide restrictions.

### AWS Organizations Hierarchy

Organization → Root → Organizational Units (OUs) → AWS Accounts

### 7.1 Organization

The organization is the overall structure used to manage multiple AWS accounts.

### 7.2 Organization Root

The root is the top-level container inside an AWS organization.

**Example:** ABC Technology.

### 7.3 Management Account

The main account used to administer the AWS organization.

**Functions:**
- Manage the organization.
- Create and manage member accounts.
- Centralized billing.
- Manage organization policies.

### 7.4 Organizational Unit (OU)

An OU is a logical container used to group AWS accounts.

**Examples:**
- Security OU
- Development OU
- Testing OU
- Production OU

### 7.5 Member Accounts

Individual AWS accounts used to run applications and create cloud resources.

**Examples of AWS services:**
- EC2
- S3
- RDS
- VPC
- Lambda

## 8. What is SCP?

SCP stands for Service Control Policy.

An SCP defines the maximum available permissions for AWS accounts in an organization.

**Example:** A company restricts certain AWS services in its development accounts.

**Important:** An SCP does not grant permissions. IAM policies must also allow the requested actions.

### Remember

- Read → View information.
- Write → Modify information.
- Admin → Administrative control.

## 9. GCP Resource Hierarchy

GCP uses a hierarchy to organize resources and manage access.

**Hierarchy:**

Organization → Folders → Projects → Resources

### 9.1 Organization

Organization is the top-level node in GCP.

- Represents a company or business.
- Provides centralized management of projects and access.
- Organization policies can be applied across the organization.

### 9.2 Folders

Folders are used to organize projects.

- They can represent departments, teams or environments.
- Multiple folders can exist inside an organization.
- Folders can contain nested folders.

### 9.3 Projects

A project is the main container for using and managing GCP services.

- Resources are created inside a project.
- Billing and APIs are managed at the project level.
- IAM permissions can be assigned at project level.

### 9.4 Resources

Resources are the actual cloud services created inside a project.

**Examples:**
- Compute Engine VM
- Cloud Storage Bucket
- VPC Network
- Google Kubernetes Engine (GKE)

### Real-Time Example

| GCP Level | Example |
|---|---|
| Organization | ABC Technology |
| Folder | Development |
| Project | DEV-Application |
| Resources | VM, Storage, Database |

## 10. Multi-Cloud Hierarchy Comparison

| Azure | AWS | GCP |
|---|---|---|
| Management Groups | Organization Root | Organization |
| Subscriptions | AWS Accounts grouped in OUs | Folders and Projects |
| Resource Groups | No direct equivalent | No direct equivalent |
| Resources | AWS Resources | GCP Resources |

**Important:** These are conceptual comparisons, not exact one-to-one equivalents. Each cloud provider has its own governance and resource model.

## 11. Day-06 Key Takeaways

- ARM manages Azure resources.
- Azure hierarchy organizes subscriptions and resources.
- Encryption protects confidential information.
- RBAC controls access based on roles and scopes.
- AWS Organizations centrally manages multiple AWS accounts.
- SCP sets permission boundaries for accounts in an organization.
- GCP hierarchy organizes organizations, folders, projects and resources.