Creates an an API Key for a user using the Octopus Deploy credentials.

### Example
```
New-OctopusAPIKey -Username John.Roberts -password "MyPassword" -Purpose "For usage with OctoPosh Module"
```

```
$creds = Get-Credential
New-OctopusAPIKey $creds -Purpose "For usage with OctoPosh Module"
```