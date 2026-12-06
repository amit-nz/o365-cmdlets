# Connect to sharepoint admin URL (note, -admin prefix)
Connect-SPOService -Url "https://your365tenant-admin.sharepoint.com"

# Delete the data (Adjust -DeleteBeforeDAys)
New-SPOSiteFileVersionBatchDeleteJob -Identity "https://your365tenant.sharepoint.com/sites/SiteName" -DeleteBeforeDays 180

# Monitor progress / view reclaimed space
Get-SPOSiteFileVersionBatchDeleteJobProgress -Identity "https://your365tenant.sharepoint.com/sites/SiteName"

# Cancel an in-progress job
Remove-SPOSiteFileVersionBatchDeleteJob -Identity "https://your365tenant.sharepoint.com/sites/SiteName"
