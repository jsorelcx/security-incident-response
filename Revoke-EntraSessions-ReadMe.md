# Incident Response: Simple Session Revocation

This is a lightweight PowerShell script designed for rapid incident response. It utilizes the Microsoft Graph SDK to bulk revoke refresh tokens for a list of compromised users.

## Prerequisites

1. **PowerShell Module:**
   ```powershell
   Install-Module Microsoft.Graph.Users.Actions
   ```

2. **Permissions:**
   The account running this script requires one of the following Microsoft Graph scopes:
   * `User.ReadWrite.All`
   * `Directory.ReadWrite.All`

## Configuration

1. Open `Revoke-SimpleSessions.ps1`.
2. Locate the `$UserUPNs` array at the top of the script.
3. Uncomment the lines and add your target UPNs:

```powershell
$UserUPNs = @(
    "john.doe@contoso.com",
    "jane.smith@contoso.com"
)
```

*Alternatively, you can uncomment the `Import-Csv` line to load users from a CSV file located at `C:\temp\CompromisedUsers.csv`.*

## Usage

Run the script directly in your PowerShell terminal:

```powershell
.\Revoke-EntraSessions.ps1
```

## Verification
The script will output `[SUCCESS]` in green for every successfully revoked session.

To verify forensically, check the **Entra ID Audit Logs**:
* **Activity:** "Invalidate all refresh tokens for a user"
* **Status:** Success
