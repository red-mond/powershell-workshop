function Get-Software {
    [CmdletBinding()]
    param (
        [string] $Computername = $env:Computername
    )
    Invoke-Command -ComputerName $Computername -ScriptBlock { 
        ## Fernzugriff
        $path = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKCU:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'

        Get-ItemProperty -Path $path -ErrorAction SilentlyContinue |
        Where-Object -FilterScript { $_.DisplayName } | 
        Select-Object -Property Publisher, DisplayName, DisplayVersion
    } | Select-Object -ExcludeProperty RunspaceId -Property *
}

function New-HelloWorld { 
    [CmdletBinding()]
    param (
        [ValidateSet('Max','Martina')]
        [string] $GivenName 
    )
    "Hallo $GivenName!"
}
