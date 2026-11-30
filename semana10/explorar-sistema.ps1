<#
.SYNOPSIS
Explorador del sistema escrito en PowerShell.

.DESCRIPTION
Recorre seis directorios del sistema Linux y muestra
su funcion y un listado de su contenido.
#>

Write-Output "Exploracion del sistema - PowerShell"
Write-Output ""
function Get-DirInfo {
    param (
        [string]$Path,
        [int]$Max = 10
    )

    Get-ChildItem -LiteralPath $Path -ErrorAction SilentlyContinue |
        Select-Object -First $Max Name, Length, LastWriteTime
}

function Show-Seccion {
    param (
        [string]$Path,
        [string]$Desc
    )

    Write-Output "=== $Path ==="
    Write-Output $Desc

    Get-DirInfo -Path $Path |
        Format-Table -AutoSize |
        Out-String |
        Write-Output

    Write-Output ("-" * 50)
    Write-Output ""
}

Show-Seccion -Path "/etc" -Desc "Configuracion del sistema."
Show-Seccion -Path "/var" -Desc "Registros y datos variables."
Show-Seccion -Path "/home" -Desc "Directorios de usuarios."
Show-Seccion -Path "/bin" -Desc "Programas esenciales."
Show-Seccion -Path "/tmp" -Desc "Archivos temporales."
Show-Seccion -Path "/proc" -Desc "Informacion virtual del kernel."

Write-Output "=== Descubrimiento ==="

Write-Output "Cmdlets con el sustantivo Item:"

Get-Command -Noun Item -CommandType Cmdlet |
    Select-Object Name, Source |
    Format-Table -AutoSize |
    Out-String |
    Write-Output

Write-Output "Ayuda de Get-ChildItem:"

Get-Help Get-ChildItem |
    Select-Object Name, Synopsis |
    Format-List |
    Out-String |
    Write-Output

Write-Output "Cantidad de elementos en /etc:"

(Get-ChildItem -LiteralPath /etc -ErrorAction SilentlyContinue).Count

Write-Output "Exploracion completada."
