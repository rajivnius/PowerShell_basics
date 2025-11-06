function ADD-Numbers{
    param(
    $num1,
    $num2
    )
    $result = $num1 + $num2
    Write-Host "Answer is: $result"
}

#function call 
ADD-Numbers -num1 20 -num2 50