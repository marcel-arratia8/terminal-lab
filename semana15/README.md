# Semana 15 - Scripting en PowerShell

## Que hace

Gestiona tareas mediante un menu interactivo,
utilizando un modulo reutilizable y almacenamiento CSV.

## Archivos

- gestor-tareas.ps1: programa principal.
- lib/Tareas.psm1: modulo de operaciones.
- datos/tareas.csv: almacenamiento de tareas.
- README.md: documentacion.

## Como se ejecuta

bash
pwsh ./gestor-tareas.ps1
pwsh ./gestor-tareas.ps1 -Ruta datos/otras-tareas.csv
pwsh -Command "Get-Help ./gestor-tareas.ps1 -Full"


## Que se aprendio

- Modulos y funciones reutilizables.
- Parametros obligatorios.
- ValidateSet.
- Manejo de excepciones con try/catch.
- Import-Csv y Export-Csv.
- Import-Module y Export-ModuleMember.
- Documentacion integrada.

## Que quedo pendiente

- Filtrar tareas por estado.
- Implementar identificadores que nunca se reutilicen.
