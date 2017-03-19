***
Known issue with Update-OctopusVariableSet not being able to handle single scopes with multiple values (eg an "Environment" scope set to 2 environments)

- [129](https://github.com/Dalmirog/OctoPosh/issues/129) Update-OctopusVariableSet cannot handle single scopes with multiple variables

***


Variable Sets (both Library's and Project's) can by modified using `Update-OctopusVariableSet` along with a JSON file with variables.

### Usage

1) `Update-OctopusVariableSet` will use the variables in the JSON file and it will either **merge** or **overwrite** the contents in the Variable Set. `Update-OctopusVariableSet` will return the updated Variable Set object. No changes will be saved to the Octopus database at this point.

2) `Update-OctopusResource` will save the updated Variable Set object on the database.

```Powershell
#1)
$UpdatedVarSet = Update-OctopusVariableSet -ProjectName "MyProject" -file "C:\Files\Variables.json" -mode Overwrite
#2)
Update-OctopusResource -resource $UpdatedVarSet
```

### Overwrite mode

All the variables from the original Variable Set will be deleted, and only the variables inside of the JSON file will be kept

### Merge mode

Variables with Identical Name and Scope will be considered matches. If two variables match, the value, prompt setting, and sensitive setting will be updated with the value of the variable from the JSON file. For example:

Let's say you have the following variable in Octopus
![](http://s6.postimg.org/szaberwn5/Basevariablesmaller.jpg)

To change the value of this variable, you'll need a variable with identical Name and Scope, but different value on the JSON file:

```JSON
{
 "Variables": [
    {
      "Name": "Variable1",
      "Value": "Updated Value",
      "Scope": {
        "Environment": [         
          "Development"
        ]        
      },
      "IsSensitive": false,
      "IsEditable": true,
      "Prompt": null
    }
  ]
}
```

If a variable with no match is found in the JSON file, it will be added as a new variable to the Variable Set. In the example below, the variable *Variable1* in the JSON file is now scoped to *Staging* and it no longer has a matching variable on the target Variable Set. A new variable will be created in this case

```JSON
{
 "Variables": [
    {
      "Name": "Variable1",
      "Value": "Updated Value",
      "Scope": {
        "Environment": [         
          "Staging"
        ]        
      },
      "IsSensitive": false,
      "IsEditable": true,
      "Prompt": null
    }
  ]
}
```

### JSON Examples

Variable with no scope
```JSON
{
 "Variables": [
    {
      "Name": "VariableName",
      "Value": "Some Value",
      "Scope": {},
      "IsSensitive": false,
      "IsEditable": true,
      "Prompt": null
    }
  ]
}
```

Multiple variables with no scope
```JSON
{
 "Variables": [
    {
      "Name": "Variable1",
      "Value": "Value1",
      "Scope": {},
      "IsSensitive": false,
      "IsEditable": true,
      "Prompt": null
    },
    {
      "Name": "Variable2",
      "Value": "Value2",
      "Scope": {},
      "IsSensitive": false,
      "IsEditable": true,
      "Prompt": null
    }
  ]
}
```

Sensitive Variable with required prompt
```JSON
{
    "Variables": [
        {
            "Name": "VariableName",
            "Value": "SomeValue",
            "Scope": {},
            "IsSensitive": true,
            "IsEditable": true,
            "Prompt": {
                "Label": "Variable 1",
                "Description": "The value of variable 1",
                "Required": true
            }
        }
    ]
}
```

Variable with multiple scopes
```JSON
{
    "Variables": [
        {
            "Name": "VariableName",
            "Value": "SomeValue",
            "Scope": {
                "Environment": [
                    "Development"
                ],
                "Role": [
                    "WebServer"
                ],
                "Machine": [
                    "MyMachineName"
                ],
                "Step": [
                    "1. Stop IIS"
                ]
            },
            "IsSensitive": false,
            "IsEditable": true,
            "Prompt": false
        }
    ]
}
```

### Scope values

If you are not sure how to add the scopes to the variables, copy the values just like they are on the Web UI.

Example: This variable scope on the UI would look like the JSON variable below

![](http://s6.postimg.org/n0wi4jdoh/variable_Scope1.jpg)

```JSON
{
    "Variables": [
        {
            "Name": "VariableName",
            "Value": "SomeValue",
            "Scope": {
                "Environment": [
                    "Development"
                ],
                "Role": [
                    "WebServer"
                ],
                "Machine": [
                    "Localhost - Dev"
                ],
                "Step": [
                    "1. Stop IIS"
                ]
            },
            "IsSensitive": false,
            "IsEditable": true,
            "Prompt": false
        }
    ]
}
```