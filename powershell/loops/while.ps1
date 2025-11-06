# $count = 1
# while ($count -le 10) {
#     Write-Host "Count is $count"
#     $count++
    
# }



# user_input 

[int]$value = Read-Host "Enter your name "
Write-Host "your value is $value"

while ($value -le 100) {
    Write-Host "your value is $value"
    $value++ 
    
}