# $score = Read-Host "enter your score"
# Write-Host "your score is $score"

# if ($score -ge 80){         # -ge means greater than or equal to
#     Write-Host "your grade is A"
# }elseif ($score -ge 70){
#     Write-Host "your grade is B"
# }elseif ($score -ge 60){
#     Write-Host "your grade is C"
# }elseif ($score -ge 50){
#     Write-Host "your grade is D"
# }else{
#     Write-Host "your grade is F"
# }


##password program##
$password = Read-Host "enter your password" -AsSecureString
Write-Host "your password is $password"
if ($password -eq 123456){
    Write-Host "your password is correct"
}else{
    Write-Host "your password is incorrect"
}