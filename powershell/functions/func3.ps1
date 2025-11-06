#password check program in powershell
function check-password{
    param(
        [string]$password
    )
    $length = $password.Length
    
    if ($length -lt 6){
        Write-Host "Weak password!" -ForegroundColor Red

    }
    elseif($length -lt 10){
        Write-Host "medium password!" -ForegroundColor  DarkYellow
    }
    else{
        Write-Host "strong password!" -ForegroundColor Green
    
    }
    return $length
}

#function call
check-password -password "123456"
check-password -password "hello1022"
check-password -password "rhruhe"
check-password -password "gerg"
check-password -password "uhrgbuksehbrgvuisegireyg"