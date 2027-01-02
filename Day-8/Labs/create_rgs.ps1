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

