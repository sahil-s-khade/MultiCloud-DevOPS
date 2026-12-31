Task 1: Azure CLI Account Management

Complete the following practical tasks:

Check Azure CLI version.

Upgrade Azure CLI.

Login to Azure using CLI.

Display the logged-in account details.

List available Azure subscriptions.

Select the required subscription.

Verify the selected subscription.

Understand the difference between az logout and az account clear.

Commands:

az --version
az upgrade
az login
az account show --output table
az account list --output table
az account set --subscription "YOUR_SUBSCRIPTION_ID"
az account show
az logout
az account clear

Task 2: Resource Group Management

Perform these operations using Azure CLI:

List all Resource Groups.

Display details of an existing Resource Group.

Check whether a Resource Group exists.

Delete the existing Resource Group named sahil-rg.

Create a new Resource Group named SahilK-rg in Central India.

Verify the newly created Resource Group.

Commands:

az group list --output table

az group show --name SahilK-rg --output table

az group exists --name SahilK-rg

az group delete --name sahil-rg --yes

az group create --name SahilK-rg --location centralindia

Task 3: Azure Tags Management

Add the following tags to SahilK-rg:

Tag

Value

Owner

Sahil

Environment

DEV

Perform these operations:

Add tags to an existing Resource Group.

Verify the tags.

Understand az tag create.

Understand az tag update and its Merge operation.

Commands:

az group update --name SahilK-rg --set tags.Owner=Sahil tags.Environment=DEV

az group show --name SahilK-rg --query tags --output json

Task 4: Azure Resource Lock

Apply a CanNotDelete lock to SahilK-rg.

Complete the following:

Create a Resource Lock.

List and verify the applied lock.

Understand the purpose of the CanNotDelete lock.

Test Resource Group deletion while the lock is active.

Remove the lock when deletion is required.

Commands:

az lock create --name SahilK-Lock --lock-type CanNotDelete --resource-group SahilK-rg

az lock list --resource-group SahilK-rg --output table

az lock delete --name SahilK-Lock --resource-group SahilK-rg

Task 5: Create Multiple Resource Groups Using Excel and PowerShell

Create an Excel workbook containing these columns:

ResourceGroupName

Location

Owner

Environment

Add the following records:

ResourceGroupName

Location

Owner

Environment

SahilK-DEV-rg

centralindia

Sahil

DEV

SahilK-TEST-rg

centralindia

Sahil

TEST

SahilK-PROD-rg

centralindia

Sahil

PROD

SahilK-UAT-rg

centralindia

Sahil

UAT

Practical Steps

Create ResourceGroups.xlsx.

Save a CSV copy as ResourceGroups.csv.

Create a PowerShell script named create-multiple-rg.ps1.

Use Import-Csv to read the CSV file.

Use foreach to process every Resource Group record.

Use az group create to create each Resource Group.

Apply Owner and Environment tags.

Verify all Resource Groups in Azure Portal or Azure CLI.

Expected Result

Four separate Resource Groups should be created:

SahilK-DEV-rg

SahilK-TEST-rg

SahilK-PROD-rg

SahilK-UAT-rg

Task 6: Practical Documentation

Capture screenshots of the following completed activities:

Azure CLI login and account details.

Resource Group deletion.

Creation of SahilK-rg.

Updated Resource Group tags.

Applied CanNotDelete lock.

Excel workbook containing Resource Group details.

PowerShell script.

Successful script execution.

Final list of created Resource Groups in Azure.

Save the screenshots inside the Day-07/Tasks/ folder.

Task 7: Interview Preparation

Answer these questions in your own words:

What is Azure CLI?

Why do we use Azure CLI instead of only Azure Portal?

What is the difference between az logout and az account clear?

What is an Azure Resource Group?

What are Azure Tags?

What is the difference between CanNotDelete and ReadOnly locks?

What is the difference between az group create and az group update?

What is the purpose of PowerShell automation?

What is the difference between Excel and CSV?

What is the purpose of Import-Csv and foreach in PowerShell?