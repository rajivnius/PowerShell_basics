# hash table 
$student = @{
    name = "raj"
    class = "10th"
    age = 18
    marks = "50"
    
}

# add value 
$student.grade = 'A+'
$student.mobile_num = "+91707077070"

# delete item 
$student.Remove("marks")

# show hash table 
$student 


# show only name 
Write-Host "Student name is : $($student.Name)"
Write-Host "Student marks is : $($student.marks)"


# change a value 
$student.age = 15
Write-Host "new age : $($student.age)"

