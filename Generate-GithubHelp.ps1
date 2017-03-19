[CmdletBinding(DefaultParameterSetName='GetHelp')]
[Alias()]    
Param
(
    # Cmdlet name
    [parameter(parametersetname = "GetHelp")]
    [string]$Module = "Octoposh",

    # Destionation directory
    [string]$Destination = $PSScriptRoot,

    [parameter(parametersetname = "GetSidebar")]
    [switch]$SidebarOnly

)

Begin
{    
    $cmdlets = Get-Command -Module $Module | select -ExpandProperty Name
    
    #Function to get the cmdlets formatted to add them to the Github wiki index
    function Get-WikiCmdlets{ 
         
        $cmdlets = Get-Command -Module Octoposh
        $list = @()
        foreach($cmdlet in $cmdlets.Name){             
            Write-Output "- [[$cmdlet|$Cmdlet]]"
            $list += "- [[$cmdlet|$Cmdlet]]"        
        }
    }

}
Process
{
    If($SidebarOnly){
                    
	    foreach($cmdlet in $cmdlets){ 
            
            Write-Output "- [[$cmdlet|$Cmdlet]]"  
         
	    }  

    } 
        
    else{
        foreach ($cmdlet in $cmdlets){

        $OutFile = Join-Path $Destination ($cmdlet + ".md")

        Write-Verbose "Processing: $outfile"
            
        If (Test-Path $OutFile){ Remove-Item $OutFile -Force}                

        $help = Get-Help $cmdlet

        "### Summary" | Out-File $OutFile -Append
        #$null = "$($help.Synopsis)`n" | Out-File $OutFile -Append
        "$($help.Synopsis)`n" | Out-File $OutFile -Append

        if(![string]::IsNullOrEmpty($help.parameters)){

            "### Parameters" | Out-File $OutFile -Append

            "| Name | DataType          | Description |" | Out-File $OutFile -Append
            "| ------------- | ----------- | ----------- |" | Out-File $OutFile -Append
        
            foreach($parameter in $help.parameters.parameter){
                $parameter.description| clip.exe ; Get-Clipboard -OutVariable description | Out-Null
                "| $($parameter.Name) | $($parameter.type.name) | $description |" | Out-File $OutFile -Append
            }

            "" | Out-File $OutFile -Append
        }

        "### Syntax" | Out-File $OutFile -Append
        #$help.syntax | clip.exe ; Get-Clipboard -OutVariable Syntax | Out-Null
        $Syntax = $help.syntax
        " ``````Powershell" | Out-File $OutFile -Append
        $syntax | Out-File $OutFile -Append
        "`````` `n" | Out-File $OutFile -Append

        "### Examples" | Out-File $OutFile -Append
        foreach ($example in $help.examples.example){
            $title = $example.title.Replace("-","").trim().insert(0,"**").insert(11,"**")

            "$title`n" | Out-File $OutFile -Append
            "$($example.remarks.text)`n" | Out-File $OutFile -Append
            " ``````Powershell `nPS C:\>$($example.code)`n `````` `n" | Out-File $OutFile -Append
        }

        Write-Verbose "Finished processing: $outfile"
    }
    
    }
}
End
{
        Get-WikiCmdlets | clip
}

