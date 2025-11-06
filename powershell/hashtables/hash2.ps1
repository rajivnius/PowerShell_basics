# check program 

$malware = @{
    ransomware = 20
    ratware = 30
    spyware = 40
    wannacry = 50
    # mallisa = 10
}

# check exist yes or not 
if ($malware.ContainsKey("ransomware")){
    Write-Host "yes! ransomware is here."
}else {
    Write-Host "no ransomware!"
}

if ($malware.ContainsKey("wannacry")){
    Write-Host "yes! wannacry is here."
}else {
    Write-Host "no wannacry!"
}

if ($malware.ContainsKey("ratware")){
    Write-Host "yes! ratware is here."
}else {
    Write-Host "no ratware!"
}

if ($malware.ContainsKey("spyware")){
    Write-Host "yes! spyware is here."
}else{
    Write-Host "no spyware!"
}

if ($malware.ContainsKey("mellisa")){
    Write-Host "yes! mellisa is here"
}else {
    Write-Host "no mellisa!"
}

Write-Host "=================================================="
