# Evidence manifest: SHA-256 + timestamps for every file in a folder (chain-of-custody record)
# Usage: powershell -File C:\VAPT\tools\collect_evidence.ps1 -Folder C:\VAPT\07_evidence_v2\P3_dynamic
param([Parameter(Mandatory=$true)][string]$Folder)
$Folder = (Resolve-Path $Folder).Path
$csv = Join-Path $Folder "evidence_manifest.csv"
$txt = Join-Path $Folder "evidence_manifest_header.txt"
$files = Get-ChildItem $Folder -Recurse -File | Where-Object { $_.Name -notlike "evidence_manifest*" } | Sort-Object FullName
$rows = foreach ($f in $files) {
  [pscustomobject]@{
    File     = $f.FullName.Substring($Folder.Length + 1)
    Bytes    = $f.Length
    Modified = $f.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")
    SHA256   = (Get-FileHash $f.FullName -Algorithm SHA256).Hash
  }
}
$rows | Export-Csv $csv -NoTypeInformation -Encoding UTF8
$csvHash = (Get-FileHash $csv -Algorithm SHA256).Hash
@(
 "Evidence manifest",
 "Folder      : $Folder",
 "Collected   : $((Get-Date).ToString('yyyy-MM-dd HH:mm:ss zzz'))",
 "Collector   : $env:USERNAME @ $env:COMPUTERNAME",
 "Files       : $($rows.Count)",
 "Manifest SHA256 : $csvHash"
) | Set-Content $txt -Encoding UTF8
Get-Content $txt
$rows | Format-Table File, Bytes, Modified, SHA256 -AutoSize