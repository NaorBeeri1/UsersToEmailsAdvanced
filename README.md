

\# UsersToEmailsAdvanced



An enterprise-grade identity utility engineered to resolve, cross-reference, and map corporate email addresses across disjointed, multi-account Active Directory landscapes. The tool automates account linking by using custom organizational attributes as a unique relational database key, mapping secondary, admin, or orphaned infrastructure identities directly back to their primary mailbox profiles.



\## 🌟 Technical Architectural Highlights



\* \*\*Cross-Account Relational Pivoting:\*\* Bypasses default LDAP reporting constraints when querying secondary corporate accounts lacking attached mailboxes. The engine extracts structural metadata (`extensionAttribute15` / Employee ID Number) from the target object and pivots to query the directory for matching linked human accounts to pull down a valid email interface.

\* \*\*Deterministic In-Memory Input De-duplication:\*\* Optimizes memory footprints during high-volume ingestion loops. The Windows Forms UI array handler automatically processes raw text entries to strip out duplicate items, terminal escape strings, and whitespace padding before initiating active execution loops.

\* \*\*Conditional Data Frame Sorting Matrix:\*\* Implements advanced sorting logic that dynamically partitions the resulting data frame. It prioritizes accounts with valid resolved mail attributes, safely pushing missing links or unmapped infrastructure accounts (`Email = "0"`) down to the bottom of the data set.

\* \*\*Seamless Local OS Integration:\*\* Leverages native runtime ecosystem capabilities by using `Invoke-Item` handlers to automatically map and spin up the structural .csv data frame into the user's default desktop spreadsheet application (e.g., Microsoft Excel) immediately upon execution.



\---



\## 🛠️ Technology Core



\* \*\*Automation Engine:\*\* PowerShell 5.1 / Core

\* \*\*Directory Schemas:\*\* Active Directory Custom Extensible Attributes (`extensionAttribute15`)

\* \*\*Core Modules:\*\* Microsoft.ActiveDirectory.Management

\* \*\*UI \& Graphics Infrastructure:\*\* Windows Forms (`System.Windows.Forms`) \& GDI+ Graphics Engine (`System.Drawing`)



\---



\## 📐 Pipeline \& Processing Workflow



1\. \*\*Input Interface Ingestion:\*\* Spawns a multi-line input box accepting unstructured text arrays of target usernames.

2\. \*\*String Sanitization \& De-duplication:\*\* Automatically filters out whitespace strings and eliminates duplicate records instantly.

3\. \*\*Identity Extraction Loop:\*\* Targets individual accounts to check for explicit email attributes, automatically triggering relational sub-queries across the directory schema if the primary mailbox is missing.

4\. \*\*Data Aggregation \& Telemetry Partitioning:\*\* Builds an in-memory collection array, matching identities up and sorting unmapped garbage values to the bottom.

5\. \*\*System Execution Delivery:\*\* Compiles a flat structured report onto the local workspace desktop and executes subsystem spreadsheet handlers automatically.



\---



\## 🚀 Local Deployment



\### Prerequisites

\* Operating an elevated administrative terminal shell (Run as Administrator).

\* Workstation equipped with Active Directory PowerShell components (RSAT) or a line of sight to a domain management host.



\### Execution

1\. Run the script from your terminal:

&#x20;  ```powershell

&#x20;  \& .\\UsersToEmailsAdvanced.ps1

