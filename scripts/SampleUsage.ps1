<#
.SYNOPSIS
    Sample usage reference for Invoke-EntraHumanRiskAudit-Reference.ps1

.NOTES
    This scaffold produces no output against a tenant in the community preview.
    No Graph connection is required to load or review the scaffold.
    These examples reflect the parameter interface of the production implementation.
#>

# Connect to Microsoft Graph (production implementation only)
# Connect-MgGraph -Scopes "AuditLog.Read.All","IdentityRiskEvent.Read.All","Policy.Read.All","Directory.Read.All"

# Run with defaults (30-day window, top 50 identities)
# .\Invoke-EntraHumanRiskAudit-Reference.ps1

# Include risk detections, shorter window
# .\Invoke-EntraHumanRiskAudit-Reference.ps1 -DaysBack 14 -IncludeRiskDetections -TopN 25

# Specify output paths
# .\Invoke-EntraHumanRiskAudit-Reference.ps1 -CsvPath "C:\Audit\results.csv" -JsonPath "C:\Audit\results.json"
