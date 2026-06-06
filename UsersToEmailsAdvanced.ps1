Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

function Show-MultiLineInputBox {
    param (
        [string]$Title = "Enter Usernames (one per line):",
        [string]$InitialText = ""
    )
    $form = New-Object System.Windows.Forms.Form
    $form.Text = $Title
    $form.Width = 600
    $form.Height = 450
    $form.StartPosition = 'CenterScreen'
    $form.Topmost = $true

    $textbox = New-Object System.Windows.Forms.TextBox
    $textbox.Multiline = $true
    $textbox.ScrollBars = 'Vertical'
    $textbox.Text = $InitialText
    $textbox.Font = New-Object System.Drawing.Font("Consolas", 10)
    $textbox.SetBounds(10, 10, 560, 330)
    $form.Controls.Add($textbox)

    $okButton = New-Object System.Windows.Forms.Button
    $okButton.Text = "Process"
    $okButton.Size = New-Object System.Drawing.Size(90, 30)
    $okButton.Location = New-Object System.Drawing.Point(250, 360)
    $okButton.DialogResult = [System.Windows.Forms.DialogResult]::OK
    $form.Controls.Add($okButton)

    $form.AcceptButton = $okButton
    $form.ShowDialog() | Out-Null

    if ($form.DialogResult -eq 'OK') {
        # Split by line and remove duplicates from the input immediately
        return $textbox.Text -split "`r?`n" |
               Where-Object { $_.Trim() -ne "" } |
               ForEach-Object { $_.Trim() } |
               Select-Object -Unique
    }
}

# === Script Start ===

$inputs = Show-MultiLineInputBox -Title "Paste Usernames (Duplicates will be removed)"
if (-not $inputs) { exit }

$results = New-Object System.Collections.Generic.List[PSObject]

foreach ($user in $inputs) {
    try {
        # 1. Fetch initial user and extensionAttribute15
        $adUser = Get-ADUser -Identity $user -Properties mail, extensionAttribute15 -ErrorAction Stop
        $idNumber = $adUser.extensionAttribute15
        $foundEmail = '0'

        # 2. Check primary account email
        if ($adUser.mail) {
            $foundEmail = $adUser.mail
        }
        # 3. If no email, search by ID Number for other accounts
        elseif ($idNumber) {
            $relatedAccounts = Get-ADUser -Filter "extensionAttribute15 -eq '$idNumber'" -Properties mail
            foreach ($account in $relatedAccounts) {
                if ($account.mail) {
                    $foundEmail = $account.mail
                    break
                }
            }
        }

        $results.Add([PSCustomObject]@{
            Username = $user
            IDNumber = if($idNumber){$idNumber} else {"N/A"}
            Email    = $foundEmail
        })

    } catch {
        # Handle "Not Found" cases
        $results.Add([PSCustomObject]@{
            Username = $user
            IDNumber = "NOT FOUND"
            Email    = "0"
        })
    }
}

# --- Sorting Logic ---
# 1. Valid emails first.
# 2. "0" emails (garbage) last.
$sortedResults = $results | Sort-Object @{Expression={$_.Email -eq '0'}; Ascending=$true}, Email

# --- Export to CSV (Excel Format) ---
$outPath = "$env:USERPROFILE\Desktop\Resolved_Users_Report.csv"
$sortedResults | Export-Csv -Path $outPath -NoTypeInformation -Encoding UTF8

Write-Host "Process Complete. Duplicates removed. Opening Excel..." -ForegroundColor Green

# Automatically open the CSV in Excel
Invoke-Item $outPath
