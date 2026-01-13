<#
.SYNOPSIS
    Bulk revokes user sessions for a list of UPNs using Microsoft Graph.
    
.DESCRIPTION
    This script connects to Microsoft Graph and invalidates the refresh tokens 
    for the specified users. This is critical for post-phishing remediation.
    
.PREREQUISITES
    - Module: Microsoft.Graph.Users.Actions
    - Permission: User.ReadWrite.All or Directory.ReadWrite.All
#>

# 1. Define your list of UPNs here (or import from CSV)
$UserUPNs = @(
    #Insert comma separated list of UPNs here 
    #"user@example.com",
)

# Alternative: Import from a CSV file with a header named 'UserPrincipalName'
# $UserUPNs = (Import-Csv "C:\temp\CompromisedUsers.csv").UserPrincipalName

# 2. Connect to Microsoft Graph
# Scopes required to revoke sessions
Connect-MgGraph -Scopes "User.ReadWrite.All"

Write-Host "Starting session revocation process..." -ForegroundColor Cyan

foreach ($UPN in $UserUPNs) {
    try {
        # trim whitespace just in case
        $TargetUser = $UPN.Trim()
        
        Write-Host "Attempting to revoke session for: $TargetUser" -NoNewline
        
        # 3. Revoke the session
        # Revoke-MgUserSignInSession returns true if successful
        $Result = Revoke-MgUserSignInSession -UserId $TargetUser -ErrorAction Stop
        
        if ($Result) {
            Write-Host " [SUCCESS]" -ForegroundColor Green
        }
    }
    catch {
        Write-Host " [FAILED]" -ForegroundColor Red
        Write-Host "  Error: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

Write-Host "Operation Complete." -ForegroundColor Cyan
