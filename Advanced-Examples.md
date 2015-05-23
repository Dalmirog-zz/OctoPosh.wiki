Below is a list of the most commonly used Advanced Examples using this module.

If you'd like to see an example here, let us know on [Gitter](https://gitter.im/Dalmirog/OctoPosh#initial)

##Creating resources

Most of the examples to create resources on Octopus involve 
- Using the `get-OctopusResourceModel` to create a resource object.
- Adding values to mandatory properties of the object.
- Using `New-OctopusResource` to create the resource.

###Project Group
```
#Create a Project Group object
$Pg = Get-OctopusResourceModel -Resource ProjectGroup

#Add a name to the Project Group
$Pg.Name = "MyProjectGroup"

#Create the Project Group
New-OctopusResource -Resource $Pg
```

###Project
```
#Create a project object
$p = Get-OctopusResourceModel -Resource Project

#Get ProjectGroup and Lifecycle to use their IDs to create the project
$pg = Get-OctopusProjectGroup -name "MyProjectGroupw"
$lc = Get-OctopusLifecycle -name "MyLifeCycle"

#Add mandatory properties to the object
$p.name = "MyNewProject"
$p.ProjectGroupID = $pg.id
$p.LifecycleId = $lc.id

#Create the project
New-OctopusResource -Resource $p
```