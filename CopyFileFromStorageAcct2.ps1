$Logfile = "C:\ImageBuild\Logs\copyfromstorage.log"    
function WriteLog
{
Param ([string]$LogString)
$Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
$LogMessage = "$Stamp $LogString"
Add-content $LogFile -value $LogMessage -Encoding UTF8
}

# Make sure the Az module is installed
if (-not (Get-Module -ListAvailable -Name Az.Storage)) {
    Install-Module -Name Az.Storage -Force
}

# Variables
$StorageAccountName = "customscriptextentions"
$ContainerName      = "applications"
$BlobName           = "npp.8.8.4.Installer.x64.exe"
$DownloadPath       = "C:\IMageBuild\npp.8.8.4.Installer.x64.exe"
$AccountKey         = "ACaGYY/3y7LaVHqVBXzVGi4WPFyv8D9IyxuRac4eR2+M//hUpvaW0DQ+0/WNhxcEd7dG3uueKYzl1KsYr9TYAw=="
$ImageLogFolder     = 'C:\ImageBuild\logs'

#Test for the C:\ImageBuilder\Logs folder and create if not present
if ({!Test-Path -Path "C:\ImageBuilder"})
    {
        New-Item -path $ImageLogFolder -ItemType Directory

    }


# Create a storage context
$ctx = New-AzStorageContext -StorageAccountName $StorageAccountName -StorageAccountKey $AccountKey
WriteLog ($writeEmptyLine + "# Storage account context created" + $writeSeperatorSpaces + $currentTime)`
# Download the blob
Get-AzStorageBlobContent -Container $ContainerName -Blob $BlobName -Destination $DownloadPath -Context $ctx -Force
WriteLog ($writeEmptyLine + "# Acquired blob and downloaded" + $writeSeperatorSpaces + $currentTime)`
WriteLog ($writeEmptyLine + "Downloaded $BlobName to $DownloadPath"+ $writeSeperatorSpaces + $currentTime)`
