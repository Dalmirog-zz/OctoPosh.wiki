*If you are looking for a specific example, leave us a question on* [![Join the chat at https://gitter.im/Dalmirog/OctoPosh](https://badges.gitter.im/Join%20Chat.svg)](https://gitter.im/Dalmirog/OctoPosh?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge&utm_content=badge)

***

Most of the examples to create resources using Octoposh involve 
- Using the `get-OctopusResourceModel` to create a resource object.
- Adding values to mandatory properties of the object.
- Passing the resource object to `New-OctopusResource`.

None of the examples below include the `-force` switch to avoid any accidents. If you want to avoid getting prompted every time you create a resource, pass the switch `-Force` to `Create-OctopusResource`


###Project Group
```Powershell
#Create a Project Group object
$ProjectGroup = Get-OctopusResourceModel -Resource ProjectGroup

#Add a name to the Project Group
$ProjectGroup.Name = "MyProjectGroup"

#Create the Project Group
New-OctopusResource -Resource $ProjectGroup
```

###Project
```Powershell
##Create an instance of a project object
$Project = Get-OctopusResourceModel -Resource Project

#Get ProjectGroup and Lifecycle to use their IDs to create the project
$ProjectGroup = Get-OctopusProjectGroup -name "MyProjectGroupw"
$LifeCycle = Get-OctopusLifecycle -name "MyLifeCycle"

#Add mandatory properties to the object
$Project.name = "MyNewProject"
$Project.ProjectGroupID = $ProjectGroup.id
$Project.LifecycleId = $LifeCycle.id

#Create the resource
New-OctopusResource -Resource $Project
```

###Environment
```Powershell
#Create an instance of an environment Object
$Environment = Get-OctopusResourceModel

#Add mandatory properties to the object
$Environment.name = "Staging"

#Create the resource
New-OctopusResource -Resource $Environment
```

###NuGet Feed
*This example adds an external NuGet feed reference to Octopus. It doesnt create NuGet feeds*
```Powershell
#Create an instance of an Nuget Feed object
$Feed = Get-OctopusResourceModel -Resource NugetFeed

#Add mandatory properties to the object
$Feed.Name = "MyExternalFeed"
$Feed.FeedUri = "https://MyFeed.com/Nuget"

#Create the resource
$Feed = New-OctopusResource -Resource $Feed
```

###Library Variable Set
*This snippet will create an empty Library Variable Set. To add variables to it see [Placeholder](http://assignments.ds106.us/files/2011/12/placeholder.png)*
```Powershell
#Create an instance of a Library Set Object
$library = Get-OctopusResourceModel -Resource LibraryVariableSet

#Add mandatory properties to the object
$library.Name = "MyVariableSet"

#Create the Library Set
New-OctopusResource -Resource $library
```

###Machines
*This code snippet doesnt install the tentacle service on the machine. It just adds the machine to an Octopus Environment. If you are trying to [provision machines automatically](http://docs.octopusdeploy.com/display/OD/Automating+Tentacle+installation), then you are already using Tentacle.exe, so perhaps you might rather keep using that to register to machine to an environment*

**Listening Machine**
```Powershell
#Create an instance of a Machine Object
$machine = Get-OctopusResourceModel -Resource Machine

#Get Environment to use the ID to create the project
$environment = Get-OctopusEnvironment -EnvironmentName Production

#Add mandatory properties to the object
$machine.name = "MyComputer" #Display name of the machine on Octopus
$machine.Uri = "https://MyURL:PORT/" #URI of the machine.
$machine.EnvironmentIds.Add($environment.id) #Environment where you want to register the machine
$machine.Thumbprint = "8A7E6157A34158EDA1B5127CB027B2A267760A4F" #Thumbprint of the machine
$machine.CommunicationStyle = "TentaclePassive" # Accepted values are "TentaclePassive" (listening) and "TentacleActive" (Polling)
$machine.Roles.Add("WebServer") #Machine R. Only one Role can be added at a time
$machine.Roles.Add("SomeOtherRole") #Machine R. Only one Role can be added at a time

New-OctopusResource -Resource $machine

```

**Polling Machine**
```Powershell
#Create an instance of a Machine Object
$machine = Get-OctopusResourceModel -Resource Machine

#Get Environment to use the ID to create the project
$environment = Get-OctopusEnvironment -EnvironmentName Production

#Add mandatory properties to the object
$machine.name = "MyComputer" #Display name of the machine on Octopus
$machine.EnvironmentIds.Add($environment.id) #Environment where you want to register the machine
$machine.Thumbprint = "8A7E6157A34158EDA1B5127CB027B2A267760A4F" #Thumbprint of the machine
$machine.CommunicationStyle = "TentacleActive" # Accepted values are "TentaclePassive" (listening) and "TentacleActive" (Polling)
$machine.Roles.Add("WebServer") #Machine R. Only one Role can be added at a time

New-OctopusResource -Resource $machine
```