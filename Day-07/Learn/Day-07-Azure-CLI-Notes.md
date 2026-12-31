#Azure CLI  

Azure CLI is a command line tool used to create , manage , update and delete azure resources 

 

We can use Azure CLI through  

VS code terminal  

Windows Power shell 

Command prompt   

Azure cloud shell  

 

 Check Azure CLI installation  

          Az  --version   --> Displays the installed azure CLI version related components. 

 

Upgrade Azure CLI  

Az upgrade   ---> Checks for and installs an available Azure CLI update  

 

Login to Azure through CLI  

Az login  ---> login to portal through CLI  

Opens a browser for authentication  

Sign in using your microsoft azure account  

Azure CLI retrives your accessible subscription  

 

Show the logged in account  

Az account show  ---> Displays the currently selected subscription and account information  

 

Use table format ---> az account show  --output table  

 

List all subscription  

Az account list –output table  ----> Displays subscription accessible to your account  

 

Select a subscription  

Az account set –subscription "your_subscription_ID"  

Replace the placeholder with your actual subscription ID  

 

Logout account information  

Az logout  --->sign out the azure CLI account  

 

Clear account information  

Az account clear ----> clears the locally cached subscription information  

 

 

 #Azure resource group  

A resource group is a logical container used to organize and manage related azure resources  

 

 

List resource group  

Az group list –output table  ---> Displays all resources groups in the selected subscription \ 

 

Show one resource group  

Az group show –name Sahilk-rg –output table  

 

Check whether a resource group exist  

Az group exist –name sahilk-rg  

 

Delete a resource group  

Az group delete –name sahil-rg –yes  

Az group delete – Deletes a resource group  

--name –specifies the resource group name  

--yes – skip the confirmation prompt  

 

Verify deletion  

Az group exists –name sahil-rg  

 

IMP – Deleting the resource group also deletes the resource inside it . A deletion lock can prevent this operation  

 

Create single group resource  

Az group create –name sahilk-rg ==location centralindia  

Az group create – creates a resource group  

--name – resource group name  

--location – resource region  

 

Create a resource group with tag in cone command  

          Az group create –name sahilk-rg –location centralindia --tags owner –sahil Environment –DEV 

       -This is single command approch create one resource greoup and assign tags at same time 

 

Update tags in exsiting resource group  

Az group update –name sahilk-rg –set tags.owner=sahil tags,environment=DEV 

 

Verify tags  

Az group show –name sahilk-rg –query tags –output json  

 

Create or replace the complete tag set using az tag create  

Az tag create –resource-id "/subscription/your subscription_ID/resourceGroups/sahilk-rg" --tags owner=sahil environment=DEV  

 

Selectively merge tags using az tag update  

Az tag update –resource-id "/subscriptions/YOUR_SUBSCRIPTION_ID/resourceGroups/SahilK-rg" --operation Merge --tags Project=MultiCloud-DevOps 

This add or updates the specified tag without replacing the other tags  

 

List tags  

     Az tag list –resource-id"/subscriptions/YOUR_SUBSCRIPTION_ID/resourceGroups/SahilK-rg" 

 

#Azure resource lock  

A resource lock helps protect Azure resources from accidental deletion or modification  

 

Two main lock types  

CanNotDelete – Prevents deletion but allows modification  

ReadOnly – Prevents modification and deletion operations  

 

Apply CannotDelete Lock  

az lock create –name  sahilk-lock CanNotDelete –resource-group sahilk-rg 

 

Verify the lock  

    Az lock list –resource-group sahilk-rg –output table  

 

Remove the lock  

Az lock delet –name Sahil-lock –resource-group sahilk-rg  

 

 

 

#Multiple resources group using script  

When you have many resources groups maintain their details in a excel file , export as CSV and let powershell create them automatically  

 

Environments example -  

DEV – Development – Developers build and test applications  

Test – Testing – QA teams test application funbctionally  

UAT – User Acceptance Testing – clients or end user verify business requirenments  

PROD – Production – the live applications used by sutomers  

 

 

We created resourceGroup.csv file  

  

#why csv – Powershell has built in command called Import-csv that reads csv file directly  

 

# Powershell script to create multiple resource group  

We created – create-multiple-rg.ps1 

File location – Day-07/labs/create-multiple-rg.ps1 

 

#Complete Script 

 

#CSV file path  

$CsvPath = join-Path #PSSCriptRoot "ResourceGroup.csv" 

 

#Check Azure login  

Write-Host "checking azure login..." 

 

az account show –output none  

 

if ($LASTEXITCODE –ne 0){ 

    Write-Host "please login to azure first." 

    Exist 1} 

#Import CSV data  

$ResourceGroups = Import.csv -path $CsvPath 

 

#create multiple resource groups  

foreach($RG in$ResourceGroups) { 

       Write-Host "creating Resource Group : $($RG.ResourcegroupName)" 

 

       Az group create ` 

          --name $RG.ResourceGroupName` 

          --location $RG.Location ` 

          --tags Owner=$RG.Owner Environment=$RG.Environment ` 

          --output table  

if ($LASTEXITCODE –eq 0) { 

    Write-Host "successfully created : $(RG.ResourceGroupName)" 

} 

else{ 

    Write-Host "Failed to create : $($RG.ResourceGroupName)" 

} 

} 

Write-Host "ResourceGroup Creation process Completed" 

 

 

$CsvPath – Stores the csv file path  

$PSScriptRoot – Gets the directory where the script is saved  

Az account show – checks azure account  

$LASTEXITCODE – Checks the previous commands exit status  

Import-Csv – Import csv records  

$ResourceGroups – store imported records  

Foreach – loops through each csv row  

$RG.ResourceGroupName - reads the resource group name  

$RG.Location - Reads the azure region  

--tags – assign tags  

Az group create – creates the resource group   

 

#Run script - .\Day-07\Labs\create-multiple-rg.ps1 

 

Verify – az group list –output table  

 

Verify tags - az group show --name SahilK-DEV-rg --query tags --output json 

 

 

 

#Remember these commands  

 

Task 

Command 

Check CLI version 

az --version 

Upgrade CLI 

az upgrade 

Login 

az login 

Show account 

az account show 

List subscriptions 

az account list --output table 

Select subscription 

az account set --subscription "ID" 

Logout 

az logout 

Clear account cache 

az account clear 

List groups 

az group list --output table 

Show group 

az group show --name SahilK-rg 

Check group existence 

az group exists --name SahilK-rg 

Create group 

az group create --name SahilK-rg --location centralindia 

Delete group 

az group delete --name sahil-rg --yes 

Update tags 

az group update --name SahilK-rg --set tags.Owner=Sahil tags.Environment=DEV 

List locks 

az lock list --resource-group SahilK-rg --output table 

Create lock 

az lock create --name SahilK-Lock --lock-type CanNotDelete --resource-group SahilK-rg 

Delete lock 

az lock delete --name SahilK-Lock --resource-group SahilK-rg 

Run script 

.\Day-07\Labs\create-multiple-rg.ps1 

 