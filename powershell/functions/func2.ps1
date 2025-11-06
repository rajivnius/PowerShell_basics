function greeting{
    param(
        [string]$Name,
        [string]$time = "day"
    )
    if ($time -eq "morning"){
        Write-Host "Good morning $Name ! how are you "

    }
    elseif($time -eq "night"){
        Write-Host "good night, $Name"
    }
    else {
        Write-Host "good day, $Name"
    }
}

#use function
greeting -Name "rajiv" -time "morning"
greeting -Name "sumit" -time "night"
greeting -Name "rahul" -time "morning"
greeting -Name "ritika" -time "night"
greeting -Name "anishka" 