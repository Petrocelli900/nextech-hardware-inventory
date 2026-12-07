param([string]$Output=(Join-Path $PWD 'inventory.json'))
$data = [ordered]@{
  timestamp = (Get-Date).ToString('o')
  cpu = @(Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores,NumberOfLogicalProcessors)
  gpu = @(Get-CimInstance Win32_VideoController | Select-Object Name,DriverVersion)
  memory = @(Get-CimInstance Win32_PhysicalMemory | Select-Object Capacity,Speed)
  disks = @(Get-CimInstance Win32_DiskDrive | Select-Object Model,Size,InterfaceType)
}
$data | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 $Output
Write-Host "Inventory saved: $Output"