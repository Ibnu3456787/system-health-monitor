# Ambil data sistem
$cpu = Get-Counter '\Processor(_Total)\% Processor Time' | Select-Object -ExpandProperty CounterSamples | Select-Object -ExpandProperty CookedValue
# Ambil data sistem
$cpu = Get-Counter '\Processor(_Total)\% Processor Time' | 
       Select-Object -ExpandProperty CounterSamples | 
       Select-Object -ExpandProperty CookedValue

$ram = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB
$disk = Get-PSDrive C | Select-Object Used, Free

$report = [PSCustomObject]@{
    CPU_Usage    = "{0:N2}" -f $cpu
    Free_RAM_MB  = "{0:N0}" -f $ram
    Disk_Used_GB = "{0:N2}" -f ($disk.Used / 1GB)
    Disk_Free_GB = "{0:N2}" -f ($disk.Free / 1GB)
    Timestamp    = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
}

# Lokasi CSV di Desktop
$csvPath = "$env:USERPROFILE\Desktop\system_health_log.csv"

# Append data ke CSV
if (Test-Path $csvPath) {
    $report | Export-Csv -Path $csvPath -NoTypeInformation -Append
} else {
    $report | Export-Csv -Path $csvPath -NoTypeInformation
}

Write-Output "✅ Data system health appended to system_health_log.csv"
