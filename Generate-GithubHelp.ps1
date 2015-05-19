[CmdletBinding(DefaultParameterSetName='Parameter Set 1')]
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

        "###Summary" | Out-File $OutFile -Append
        $null = "$($help.Synopsis)`n" | Out-File $OutFile -Append

        $help.syntax | clip.exe ; Get-Clipboard -OutVariable Syntax | Out-Null
        "###Syntax" | Out-File $OutFile -Append
        " `````` `n$($syntax)`n `````` `n" | Out-File $OutFile -Append

        "###Examples" | Out-File $OutFile -Append
        foreach ($example in $help.examples.example){
            $title = $example.title.Replace("-","").trim().insert(0,"**").insert(11,"**")

            "$title`n" | Out-File $OutFile -Append
            "$($example.remarks.text)`n" | Out-File $OutFile -Append
            " `````` `nPS C:\>$($example.code)`n `````` `n`n" | Out-File $OutFile -Append
        }

        Write-Verbose "Finished processing: $outfile"
    }
    
    }
}
End
{
        
}
