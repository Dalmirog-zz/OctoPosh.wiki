Variable Sets (both Library's and Project's) can by modified using `Update-OctopusVariableSet` along with `Update-OctopusResource` and a JSON file with variables.

The way it works is:

1) `Update-OctopusVariableSet` will use the variables in the JSON file and it will either **merge** or **overwrite** the contents in the Variable Set. `Update-OctopusVariableSet` will return the updated Variable Set object. No changes will be saved to the Octopus database at this point.

2) `Update-OctopusResource` will save the updated Variable Set object on the database.

### Overwrite mode

All the variables from the original Variable Set will be deleted, and only the variables inside of the JSON file will be kept

### Merge mode