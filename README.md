# Security Incident Response

A collection of PowerShell scripts and tools designed to aid in the rapid response and remediation of security incidents, specifically within Microsoft 365 and Entra ID environments.

## Repository Contents

### 1. Identity Remediation
* **Script:** `Revoke-EntraSessions.ps1`
* **Description:** Rapidly revokes refresh tokens for a list of compromised User Principal Names (UPNs) to force re-authentication.
* **Documentation:** [View detailed usage instructions](Revoke-EntraSessions-ReadMe.md)

## Getting Started

### Prerequisites
The scripts in this repository primarily rely on the **Microsoft Graph PowerShell SDK**. Ensure you have the necessary modules installed on your incident response workstation:

```powershell
Install-Module Microsoft.Graph.Users.Actions -Scope CurrentUser
```

### Usage
1. Clone this repository:
   ```bash
   git clone [https://github.com/jsorelcx/security-incident-response.git](https://github.com/jsorelcx/security-incident-response.git)
   ```
2. Navigate to the script directory.
3. Review the specific documentation (`*-ReadMe.md`) for the tool you intend to use before execution.

## Disclaimer
These scripts are provided "as-is" for use in incident response scenarios. **Always test** in a non-production environment before deploying during a live incident.

## License
Licensed under GPL-3.0. See [LICENSE](LICENSE) for full details.
