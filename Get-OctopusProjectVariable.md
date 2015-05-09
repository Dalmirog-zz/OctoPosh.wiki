###Summary
This cmdlet retrieves a list of Project Variable Sets by project.

###Output object properties
| Name | Description|
| ------------- | ----------- |
| ProjectName      | Name of the project of the variable set|
| Variables      | A hashtable with all the variables contained on the variable set and its values|
| LastModifiedOn      | Last time the Variable Set was modified|
| LastModifiedby   | Last person who modified the variable set|
| Resource   | The plain Octopus .net object|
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
