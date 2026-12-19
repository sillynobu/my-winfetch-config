

$logo = "Windows 11"

$imgwidth = 34

$alphathreshold = 10


# 2. Only list display items inside @( ... )
@(
    "blank"
    "blank"    
    "blank"    
    "blank"    

    "os"

    "blank"

    "cpu"
    "gpu"
    "memory"

    "blank"

    "uptime"
    "datetime"
)

function info_datetime {
    return @{
        title = "date"
        content = (Get-Date -Format "dd.MM.yyyy HH:mm")
    }
}

function info_os {
    return @{
        title = "distro"
        content = (Get-ComputerInfo).WindowsProductName
    }
}

function info_kernel {
    return @{
        title = "kernel"
        content = (Get-ComputerInfo).OsVersion
    }
}

function info_memory {
    $mem = Get-CimInstance Win32_OperatingSystem
    $used = [math]::Round(($mem.TotalVisibleMemorySize-$mem.FreePhysicalMemory)/1MB,2)
    $total = [math]::Round($mem.TotalVisibleMemorySize/1MB,2)

    return @{
        title = "ram"
        content = "$used GB / $total GB"
    }
}
