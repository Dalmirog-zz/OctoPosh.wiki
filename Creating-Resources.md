Most of the examples to create resources on Octopus involve 
- Using the `get-OctopusResourceModel` to create a resource object.
- Adding values to mandatory properties of the object.
- Passing the resource object to `New-OctopusResource`.

###Project Group
```
#Create a Project Group object
$ProjectGroup = Get-OctopusResourceModel -Resource ProjectGroup

#Add a name to the Project Group
$ProjectGroup.Name = "MyProjectGroup"

#Create the Project Group
New-OctopusResource -Resource $ProjectGroup
```

###Project
```
#Create a project object
$Project = Get-OctopusResourceModel -Resource Project

#Get ProjectGroup and Lifecycle to use their IDs to create the project
$ProjectGroup = Get-OctopusProjectGroup -name "MyProjectGroupw"
$LifeCycle = Get-OctopusLifecycle -name "MyLifeCycle"

#Add mandatory properties to the object
$Project.name = "MyNewProject"
$Project.ProjectGroupID = $ProjectGroup.id
$Project.LifecycleId = $LifeCycle.id

#Create the project
New-OctopusResource -Resource $Project
```

###Environment
```
$Environment = Get-OctopusResourceModel

$Environment.name = "Staging"

New-OctopusResource -Resource $Environment
```

###NuGet Feed
*This example adds an external NuGet feed to Octopus*
```
$Feed = Get-OctopusResourceModel -Resource NugetFeed

$Feed.Name = "MyExternalFeed"
$Feed.FeedUri = "https://MyFeed.com/Nuget"

$Feed = New-OctopusResource -Resource $Feed
```

###Library variable set
```
$library = Get-OctopusResourceModel -Resource LibraryVariableSet

$library.Name = "MyVariableSet"

New-OctopusResource -Resource $library
```