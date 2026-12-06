# Print installed programs on this Windows server as CSV
# (same columns as the Change Tracking export).
# Usage: .\collect-software.ps1 > software-<hostname>.csv
$keys = @(
    'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
)
Get-ItemProperty $keys -ErrorAction SilentlyContinue |
    Where-Object { $_.DisplayName } |
    Select-Object @{n='Computer';e={$env:COMPUTERNAME}},
                  @{n='SoftwareName';e={$_.DisplayName}},
                  @{n='CurrentVersion';e={$_.DisplayVersion}},
                  @{n='Publisher';e={$_.Publisher}},
                  @{n='SoftwareType';e={'Application'}} |
    Sort-Object SoftwareName -Unique |
    ConvertTo-Csv -NoTypeInformation
