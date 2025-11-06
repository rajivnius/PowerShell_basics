# basic program
Write-Host "--- Example 1: Try-Catch ---" -ForegroundColor Green
try {
    $result = 10 / 0 # this is error
    Write-Host "result: $result"
}
catch {
    Write-Host "error message: $_" -ForegroundColor
}

# try open file
Write-Host "`n--- Example 2: File Error ---" -ForegroundColor Green
try {
    # this file not exist so error 
    $contennt = Get-Content "/home/alpha/code/powershell/nothing.txt"
}
catch {
    Write-Host "File don't exist: $_" -ForegroundColor
}

# try-catch-finally - cleanup
Write-Host "`n--- Example 3: Try-Catch-Finally ---" -ForegroundColor Green


try {
    Write-Host "Step 1: Kuch kaam kar rahe hain..."
    $number = "hello"
    $result = $number + 5  # Error - string ko number se add nahi kar sakte
}
catch {
    Write-Host "Error pakdi gayi: $_" -ForegroundColor Red
}
finally {
    # Chahe error ho ya na ho, yeh block ZARUR chalega
    Write-Host "Finally block - Cleanup ho gayi!" -ForegroundColor Yellow
}

# 4. Multiple Catch Blocks
# ============================================
Write-Host "`n--- Example 4: Multiple Errors ---" -ForegroundColor Green

try {
    $file = Get-Content "C:\test.txt" -ErrorAction Stop
}
catch [System.IO.FileNotFoundException] {
    Write-Host "Specific Error: File nahi mili!" -ForegroundColor Red
}
catch {
    Write-Host "Koi aur error: $_" -ForegroundColor Red
}


# ============================================
# 5. -ErrorAction - Error ko control karna
# ============================================
Write-Host "`n--- Example 5: ErrorAction ---" -ForegroundColor Green

# -ErrorAction Stop = error ko pakdo, program band karo
# -ErrorAction Continue = error ignore karo, aage badho
# -ErrorAction SilentlyContinue = kuch mat batao, chup chap aage badho

Write-Host "Iphone.txt dhundhte hain (silently)..."
Get-Content "C:\iphone.txt" -ErrorAction SilentlyContinue
Write-Host "Done! Koi error message nahi aaya" -ForegroundColor Cyan


# ============================================
# 6. Real-life Example - Calculator
# ============================================
Write-Host "`n--- Example 6: Real Calculator ---" -ForegroundColor Green

function SafeCalculator($num1, $num2, $operation) {
    try {
        if ($operation -eq "divide") {
            if ($num2 -eq 0) {
                throw "Zero se divide nahi kar sakte!"
            }
            $result = $num1 / $num2
        }
        elseif ($operation -eq "add") {
            $result = $num1 + $num2
        }
        else {
            throw "Operation galat hai: $operation"
        }
        
        Write-Host "Jawab: $result" -ForegroundColor Green
        return $result
    }
    catch {
        Write-Host "Calculator Error: $_" -ForegroundColor Red
        return $null
    }
}

# Calculator use karo
SafeCalculator 20 5 "divide"
SafeCalculator 10 0 "divide"  # Ye error dega
SafeCalculator 15 3 "add"