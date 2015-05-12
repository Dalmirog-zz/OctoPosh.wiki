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

**Getting the variable set of one project**
```
Get-OctopusProjectVariable -Projectname MyProject
```
or
```
Get-OctopusProject -name MyProject | Get-OctopusProjectVariable
```

The output should look like this
```
ProjectName    : MyProject
Variables      : {@{Name=ConnectionString; Value=Server=myServerAddress;Database=myDataBase;User Id=myUsername;
                 Password=myPassword;; Scope=Environment = (Environments-38) && Role = (Test-RoleA); IsSensitive=False; IsEditable=True; Prompt=}, 
                 @{Name=SiteName; Value=MySite; Scope=Role = (WebServer); IsSensitive=False; IsEditable=True; 
                 Prompt=Octopus.Platform.Model.VariablePromptOptions}}
LastModifiedOn : 5/4/2015 11:41:00 AM -03:00
LastModifiedBy : dalmiro
Resource       : Octopus.Client.Model.VariableSetResource
```

If you wanna see the names and values of the variables in a more readable way, just expand the **Variables** Property
```
Get-OctopusProjectVariable -Projectname MyProject | Select -ExpandProperty Variables
```
```
Name        : ConnectionString
Value       : Server=myServerAddress;Database=myDataBase;User Id=myUsername;
              Password=myPassword;
Scope       : {[Environment, Environments-38], [Role, Test-RoleA]}
IsSensitive : False
IsEditable  : True
Prompt      : 

Name        : SiteName
Value       : MySite
Scope       : {[Role, WebServer]}
IsSensitive : False
IsEditable  : True
Prompt      : Octopus.Platform.Model.VariablePromptOptions
```




**Getting all the variable sets that include a variable with a specific name**

```
$VariableName = "ConnectionString"
Get-OctopusProjectVariable | where {$_.variables.name -eq $VariableName}
```


**Getting all the variable sets that include a variable with a specific value**

```
$VariableValue = "MySiteName"
Get-OctopusProjectVariable | where {$_.variables.value -eq $VariableValue}
```


**Getting the variable sets of all the projects inside a Project Group**

```
Get-OctopusProjectGroup -Name test | select -ExpandProperty Projects | Get-OctopusProjectVariable
```
