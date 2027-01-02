#read the excel files  

$rows = Import-Excel -path "C:\Users\Dell\OneDrive\MultiCloud-DevOPS\Day-8\Labs\rgs.xlsx" 

#Loop through each row and create the resource group  

foreach ($row in $rows) { 

    $rgName = $row.name.Trim() 

    $location = $row.Location.Trim() 

 
 

    #Build the tags array  

    $tags = @{} 

    if($row.Env) {$tags += "Env = $row.Env.Trim()}"} 

    if($row.Owner) {$tags += "Owner = $row.Owner.Trim()}"} 

    if($row.Project) {$tags += "Project = $row.Project.Trim()}"} 

 
 

    write-host "Creating resource group: $rgName in location: $location with tags: $(($tags | Out-String))" 

 
 

    if($tags.count -gt 0){ 

        az group create --name $rgName --location $location --tags $tags --output none 

    } else { 

        az group create --name $rgName --location $location --output none 

         

    } 

} 

 
 

write-host "Resource groups created successfully." 

 
 
 

#The main purpose of this script  

Read multiple resource group details from an excel file  

Loop through every excel row  

Extract resource group name , location and tags  

Create each resource group automatically in azure  

 

#Read the Excel file  

$rows = Import-Excel –path "Your path for excel file" 

$rows – Poweshell variable that stores the excel data . 

Import-Excel – Command provided by the ImportExcel module to read excel files  

-path – Specifies the location of the excel  

The Quoted text is the full file path  

 

----> We want to get all resource group information from excel without manually entering every name and location For example , $roes conatin all four records from our example excel sheet  

 

#Loop through each row  

Foreach ($row in $rows) {  

Foreach – Looping statement in powershell  

$row – stores one excel row at a time  

$rows – contains all excel rows  

----> Suppose excel contains four resource group The loop runs for four time  

 

#Extract resource group name and location  

$rgName = $row.name.Trim() 

$location- $row.location.Trim() 

 

$row.name - Gets the resource group name from the excel column named name  

$row.location - gets the location from the excel column named location  

.Trim() - removes unnecessary spaces from the beginning and end of text  

 

#Build the tags  

$tags =@{} 

If ($rows.Env) {$tags += "Env = $row.Env.trim()"} 

If ($row.Owner) {$tags += "Owner = $row.Owner.Trim()"} 

If ($row.project) {$tags += "Project = $row.project.Trim()"} 

 

What is @{} - It creates an empty powershell hashtable - A hashtable stores information as key value pairs  

If() - It checks whether a value exists before adding it  

If($rows.Env) - If the excel ENV column conatins a value execute the code inside the condition  

 

 

#Display the information   

Write-Host "creating resource group :$rgname in location :$location with tags :$(($tags | out-string))" 

 

Write-host – Displays a message in the PowerShell terminal  

$rgName – Displays the resource group name  

$loaction – Displays its Azure location  

$tags – Displays the tags  

Out –string – converts the hashtable output into text  

$() - Evalutes an expression inside the string  

 

---> To see which resource group the script is currently processing  

 

 

#Check whether tags exist  

If ($tags.count -gt 0) { 

Count – counts the number of entries in the hashtable  

-gt – means greater than  

0 –zero  

 

--->If the tags count is greater than zero create the resource group with tags  

 

#create the resource group  

Az group create –name $rgName –location $location –tags $tags  --output none  

 

Az – runs azure CLI  

Group – works with resource groups  

Create – creates a resource group  

--name – specifies resource group name  

--location – specifies azure region  

--tags – adds tags  

--output none – hides the detailed JSON output  

 

----> PowerShell handles the automation and loops while azure CLI performs the actual azure operation  

 

#If tags are empty use - 

Az group create –name $rgName –location $location –output none   

 

#Important commands 

 

Command / Symbol 

Meaning 

$variable 

Stores data 

Import-Excel 

Reads Excel file 

foreach 

Loops through records 

.Trim() 

Removes extra spaces 

@DIL0 

Creates a hashtable 

if 

Checks a condition 

-gt 

Greater than 

.Count 

Counts items 

Write-Host 

Displays terminal messages 

Out-String 

Converts output to text 

$() 

Evaluates an expression 

$LASTEXITCODE 

Gets the last native command's exit code 

az group create 

Creates Azure Resource Group 

 