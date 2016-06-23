[CmdletBinding()]    
Param
(
    # Module to get help files from
    [Parameter(Mandatory = $true)]
    [string]$Module,

    # Destination directory
    [string]$Wikisource = $PSScriptRoot,

    # Mode. Sidebar el CMDlets
    [Parameter(Mandatory = $true)]
    [ValidateSet('SideBar','Cmdlets')] 
    [String]$Mode

)

Begin
{    
    $cmdlets = Get-Command -Module $Module | select -ExpandProperty Name
    
    #Function to get the cmdlets formatted to add them to the Github wiki _sidebar.md
    function Get-WikiCmdlets{ 
         
        $cmdlets = Get-Command -Module Octoposh
        $list = @()
        foreach($cmdlet in $cmdlets.Name){             
            #Write-Output "- [[$cmdlet|$Cmdlet]]"
            $list += "- [[$cmdlet|$Cmdlet]]"        
        }
        return $list
    }

}
Process
{
    If($Mode -eq "Sidebar"){
        
        <#
        #This rather nasty function's goal is to programatically generate the content of _sidebar.md 
        using the comdlets provided by "Get-commands -module $modulename"        

        The tricky part is that the cmdlets need to be injected in the "cmdlets" section of it, which is RIGHT IN THE MIDDLE
        
        So it goes like this:
        #>
        Write-Verbose "Generating sidebar"
        $sidebarFile = "$Wikisource\_Sidebar.md"

        #Get the current content of _Sidebar.md
        $Originalsidebar = Get-Content $sidebarFile

        Write-Verbose "Lines on the sidebar before magic: $($originalSidebar.count)"

        #Create a hastable that will hold the line number where the marks "[//]:start" & "[//]:end" were inserted on _sidebar.md
        $marks = @{ start = $null
                    end = $null}

        foreach($line in $Originalsidebar){
            If($line -like "*:start*"){
                #Getting the line number of the line that says "[//]:Start"
                $marks.start = $Originalsidebar.IndexOf($line)
            }
            elseIf($line -like "*:end*"){

                #Getting the line number of the line that says "[//]:End"
                $marks.end = $Originalsidebar.IndexOf($line) 
            }
        }
        #Clear the content of _sidebar.md
        Clear-Content $sidebarFile

        #Inject into _sidebar.md eveything that used to be there from lines 0 to the line that had "[//]:Start"
        $Originalsidebar[0..$marks.start] | Out-File $sidebarFile -Append

        #Inject into _sidebar.md the actual cmdlet names in the format "- [[cmdletname|Cmdletname]]" 
        Get-WikiCmdlets | Out-File $sidebarFile -Append

        If($PSCmdlet.MyInvocation.BoundParameters["Verbose"].IsPresent){
            $Finalsidebar = Get-Content $sidebarFile
            Write-Verbose "Lines on the sidebar after magic: $($FinalSidebar.count)"
        }

        #Inject into _sidebar.md eveything that used to be there from line that had "[//]:end" to the last line
        $Originalsidebar[($marks.end)..($Originalsidebar.Count)] | Out-File $sidebarFile -Append
    } 
        
    else{
        foreach ($cmdlet in $cmdlets){

        $OutFile = Join-Path $Wikisource ($cmdlet + ".md")

        Write-Verbose "Processing: $outfile"
            
        If (Test-Path $OutFile){ Remove-Item $OutFile -Force}                

        $help = Get-Help $cmdlet

        "###Summary" | Out-File $OutFile -Append
        #$null = "$($help.Synopsis)`n" | Out-File $OutFile -Append
        "$($help.Synopsis)`n" | Out-File $OutFile -Append

        if(![string]::IsNullOrEmpty($help.parameters)){

            "###Parameters" | Out-File $OutFile -Append

            "| Name | DataType          | Description |" | Out-File $OutFile -Append
            "| ------------- | ----------- | ----------- |" | Out-File $OutFile -Append
        
            foreach($parameter in $help.parameters.parameter){
                $parameter.description| clip.exe ; Get-Clipboard -OutVariable description | Out-Null
                "| $($parameter.Name) | $($parameter.type.name) | $description |" | Out-File $OutFile -Append
            }

            "" | Out-File $OutFile -Append
        }

        "###Syntax" | Out-File $OutFile -Append
        #$help.syntax | clip.exe ; Get-Clipboard -OutVariable Syntax | Out-Null
        $Syntax = $help.syntax
        " ``````Powershell" | Out-File $OutFile -Append
        $syntax | Out-File $OutFile -Append
        "`````` `n" | Out-File $OutFile -Append

        "###Examples" | Out-File $OutFile -Append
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
        
}

