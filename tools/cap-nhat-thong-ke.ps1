<#
 Cập nhật stats/downloads.json từ một file JSON do chủ xuất tay (số tổng hợp, không IP/máy/email).
 Cách dùng:  .\tools\cap-nhat-thong-ke.ps1 -Nguon D:\duong-dan\so-lieu-xuat-tay.json
 File nguồn theo khuôn stats/downloads-nhap-tay.mau.json. Script KHÔNG kết nối mạng, KHÔNG đăng nhập đâu cả.
#>
param([Parameter(Mandatory=$true)][string]$Nguon)
$ErrorActionPreference = 'Stop'
$goc = Split-Path -Parent $PSScriptRoot
$in = Get-Content -Raw -Encoding UTF8 $Nguon | ConvertFrom-Json
if ($null -eq $in.total_downloads -or $in.total_downloads -lt 0) { throw 'total_downloads thiếu hoặc âm' }
# Chỉ giữ các trường tổng hợp được phép công khai
$out = [ordered]@{
  updated         = [string]$in.updated
  source          = 'xuất tay từ hệ thống thống kê của chủ / hand-exported aggregate'
  total_downloads = [int64]$in.total_downloads
  by_version      = $in.by_version
  by_month        = $in.by_month
}
$json = $out | ConvertTo-Json -Depth 6
if ($json -match '(\d{1,3}\.){3}\d{1,3}|@') { throw 'Phát hiện IP/email trong dữ liệu — dừng.' }
[IO.File]::WriteAllText((Join-Path $goc 'stats\downloads.json'), $json, (New-Object Text.UTF8Encoding $false))
"Đã cập nhật stats\downloads.json: tổng $($out.total_downloads) lượt tải."
