*If you are looking for a specific example, leave us a request on * [![Join the chat at https://gitter.im/Dalmirog/OctoPosh](https://badges.gitter.im/Join%20Chat.svg)](https://gitter.im/Dalmirog/OctoPosh?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge&utm_content=badge)
***

Most of the examples to modify resources using Octoposh involve 
- Using the `get-Oc octopusX` cmdlet to retrieve the resource you want to modify.
- Modifying the properties of the resource object.
- Passing the resource object to `Update-OctopusResource`.

None of the examples below include the `-force` switch to avoid any accidents. If you want to avoid getting prompted every time you update a resource, pass the switch `-Force` to `Update-OctopusResource`

###Machines

Enable/Disable a machine
```Powershell
$machine = Get-OctopusMachine -MachineName "SQL_Production" 
$machine.resource.isdisabled = $true #Set to $False to enable the machine/s
$machine | Update-OctopusResource
```

Enable/Disable all the machines in an environment
```Powershell
$machines = Get-OctopusMachine -Environment UAT
$machines | %{$_.isdisabled = $true} #Set to $False to enable the machine/s
$machines | update-OctopusResource
```

Updating Roles - https://gist.github.com/Dalmirog/a9a84bc260f40aa445d7