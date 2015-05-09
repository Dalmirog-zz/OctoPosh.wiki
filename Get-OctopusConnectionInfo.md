###Summary
Gets the currently configured Octopus Info (Server URL and API Key)

###Output object properties
| Name | Description|
| ------------- | ----------- |
| OctopusURL      | Currently setup URL. Basically the value of $env:OctopusURL|
| OctopusAPIKey      | Currently setup API Key. Basically the value of $env:OctopusApiKey|

### Example
```
Get-OctopusConnectionInfo
```