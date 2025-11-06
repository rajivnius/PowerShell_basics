# store global array for students
$students = @()

# ========== ADD STUDENT ==========
function Add-Student {
    param(
        [string]$name,
        [int]$rollno,
        [double]$marks
    )
    
    try {
        # validation
        if ([string]::IsNullOrWhiteSpace($name)) {
            throw "student name is empty"
        }
        if ($rollno -le 0) {
            throw "rollno must be positive"
        }
        if ($marks -lt 0 -or $marks -gt 100) {
            throw "marks must be between 0 and 100"
        }
        
        # check if student already exist
        $existing = $students | Where-Object { $_.RollNo -eq $rollno }
        if ($existing) {
            throw "RollNo $rollno already exists"
        }
        
        # create student object
        $studentObj = @{
            Name      = $name
            RollNo    = $rollno
            Marks     = $marks
            Grade     = Get-Grade $marks
            Timestamp = Get-Date
        }
        
        $script:students += $studentObj
        Write-Host "✓ add Student: $name (Roll: $rollno, Marks: $marks)" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ error during add student: $_" -ForegroundColor Red
        return $false
    }
}

# ========== CALCULATE GRADE ==========
function Get-Grade {
    param([double]$marks)
    
    try {
        if ($marks -ge 90) {
            return "A+"
        }
        elseif ($marks -ge 80) {
            return "A"
        }
        elseif ($marks -ge 70) {
            return "B"
        }
        elseif ($marks -ge 60) {
            return "C"
        }
        elseif ($marks -ge 50) {
            return "D"
        }
        else {
            return "F"
        }
    }
    catch {
        Write-Host "✗ error while calculate grade: $_" -ForegroundColor Red
        return "N/A"
    }
}

# ========== GET STUDENT BY ROLL NO ==========
function Get-StudentByRoll {
    param([int]$rollNo)
    
    try {
        if ($rollNo -le 0) {
            throw "Roll number must be positive"
        }
        
        $student = $students | Where-Object { $_.RollNo -eq $rollNo }
        
        if ($null -eq $student) {
            throw "Roll number $rollNo ka koi student nahi mila"
        }
        
        return $student
    }
    catch {
        Write-Host "✗ Error: $_" -ForegroundColor Red
        return $null
    }
}

# ========== UPDATE MARKS ==========
function Update-StudentMarks {
    param(
        [int]$rollNo,
        [double]$newMarks
    )
    
    try {
        # Validation
        if ($newMarks -lt 0 -or $newMarks -gt 100) {
            throw "Marks must be between 0 and 100"
        }
        
        $student = $students | Where-Object { $_.RollNo -eq $rollNo }
        
        if ($null -eq $student) {
            throw "Student nahi mila"
        }
        
        # Update marks
        $student.Marks = $newMarks
        $student.Grade = Get-Grade $newMarks
        
        Write-Host "✓ Marks update: Roll $rollNo - Naaye marks: $newMarks (Grade: $($student.Grade))" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ Error marks update karte waqt: $_" -ForegroundColor Red
        return $false
    }
}

# ========== SHOW ALL STUDENTS ==========
function Show-AllStudents {
    try {
        if ($students.Count -eq 0) {
            Write-Host "Koi student nahi hai!" -ForegroundColor Yellow
            return
        }
        
        Write-Host "`n========== STUDENT LIST ==========" -ForegroundColor Cyan
        Write-Host "$('{0,-5}' -f 'Roll') | $('{0,-15}' -f 'Name') | $('{0,-7}' -f 'Marks') | $('{0,-5}' -f 'Grade')" -ForegroundColor Cyan
        Write-Host "=================================" -ForegroundColor Cyan
        
        foreach ($student in $students | Sort-Object RollNo) {
            $gradeColor = switch ($student.Grade) {
                "A+" { "Green" }
                "A" { "Green" }
                "B" { "Yellow" }
                "C" { "Yellow" }
                "D" { "Yellow" }
                "F" { "Red" }
            }
            
            Write-Host "$('{0,-5}' -f $student.RollNo) | $('{0,-15}' -f $student.Name) | $('{0,-7}' -f $student.Marks) | $('{0,-5}' -f $student.Grade)" -ForegroundColor $gradeColor
        }
        Write-Host "=================================" -ForegroundColor Cyan
    }
    catch {
        Write-Host "✗ Error: $_" -ForegroundColor Red
    }
}

# ========== DELETE STUDENT ==========
function Remove-Student {
    param([int]$rollNo)
    
    try {
        $student = $students | Where-Object { $_.RollNo -eq $rollNo }
        
        if ($null -eq $student) {
            throw "Student nahi mila"
        }
        
        $script:students = $students | Where-Object { $_.RollNo -ne $rollNo }
        Write-Host "✓ Student delete: Roll $rollNo" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ Error delete karte waqt: $_" -ForegroundColor Red
        return $false
    }
}

# ========== EXPORT TO FILE ==========
function Export-StudentsToFile {
    param([string]$filePath)
    
    try {
        if ([string]::IsNullOrWhiteSpace($filePath)) {
            throw "File path valid nahi hai"
        }
        
        if ($students.Count -eq 0) {
            throw "Koi student nahi hai export karne ke liye"
        }
        
        # Create file
        $csv = $students | ConvertTo-Csv -NoTypeInformation
        Set-Content -Path $filePath -Value $csv -Force
        
        Write-Host "✓ File save: $filePath" -ForegroundColor Green
        Write-Host "Total records: $($students.Count)" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ Error file save karte waqt: $_" -ForegroundColor Red
        return $false
    }
    finally {
        Write-Host "Export process complete" -ForegroundColor Gray
    }
}

# ========== MAIN PROGRAM ==========
Write-Host "========== STUDENT GRADE SYSTEM ==========" -ForegroundColor Cyan

# Add some students
Add-Student "Raj Kumar" 101 85
Add-Student "Priya Singh" 102 92
Add-Student "Amit Patel" 103 78
Add-Student "Neha Sharma" 104 65
Add-Student "Rohan Gupta" 105 48

# Show all
Show-AllStudents

# Update marks
Write-Host "`n--- Updating Marks ---" -ForegroundColor Cyan
Update-StudentMarks 103 88
Update-StudentMarks 105 72

# Show all again
Show-AllStudents

# Get specific student
Write-Host "`n--- Getting Specific Student ---" -ForegroundColor Cyan
$student = Get-StudentByRoll 102
if ($student) {
    Write-Host "Name: $($student.Name), Marks: $($student.Marks), Grade: $($student.Grade)" -ForegroundColor Green
}

# Export to file
Write-Host "`n--- Exporting Data ---" -ForegroundColor Cyan
Export-StudentsToFile "./student_report.csv"

# Error handling - invalid operations
Write-Host "`n--- Testing Error Handling ---" -ForegroundColor Cyan
Add-Student "Test" -1 50          # Invalid roll
Add-Student "Test2" 101 150       # Marks out of range
Get-StudentByRoll 999             # Student not found
Update-StudentMarks 101 -10       # Invalid marks