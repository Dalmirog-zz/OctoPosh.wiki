###Summary
This cmdlet returns info about Octopus machines (tentacles)

###Output object properties
| Name | Description|
| ------------- | ----------- |
| MachineName      | Name of the machine on Octopus|
| MachineID      | ID of the machine|
| Thumbprint      | Thumbprint of the machine|
| URI   | URI that was used to register the machine on Octopus|
| IsDisabled   | True/False if the machine is disabled or not|
| EnvironmentName   | Name of the environment to which the machine belongs. If a machine belongs to multiple environments, one entry will be returned by environment|
| Roles   | Roles assigned to the machine|
| Squid   | Squid of the machine|
| CommunicationStyle   | Communication style of the machine. At the time of writing this, the only 2 values accepted are "Polling" and "Listening"|
| Status   | Status of the machine|
| LastModifiedOn   | Date of the last time the machine configuration was modified|
| LastModifiedBy   | User that modified the machine configuration the last time|
| Resource   | The plain Octopus .net object |

###Examples

**Gets the machine with the name "Database_Prod"**

```
PS C:\>Get-OctopusMachine -Name "Database_Prod"
```

**Gets all the machines which name is like "*_Prod"**
```
PS C:\>Get-OctopusMachine -Name "*_Prod"
```

**Gets all the machines on the environments "Staging","UAT"**
```
PS C:\>Get-OctopusMachine -EnvironmentName "Staging","UAT"
```

**Gets all the machines with the string "*:10933" at the end of the URL**
```
PS C:\>Get-OctopusMachine -URL "*:10933"
```

**Gets all the machines registered in "Listening" mode. "Polling" is also a valid value**
```
PS C:\>Get-OctopusMachine -Mode Listening
```


