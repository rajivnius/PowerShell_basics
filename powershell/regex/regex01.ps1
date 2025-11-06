# $text = "hello world!"
# $text -match "world" # if string is match is => True

# # case sensitive matching
# $phone = "call me 7041746481"
# $phone -match "[0-8]+" # patter => one and one more digits


# # extract matched text

$email = "Contect: john@example.com"

if ($email -match "(\w+)@(\w+\.\w+)"){
    Write-Host "Full match : $($Matches[0])"
    Write-Host "Username:$($Matches[1])"
    Write-Host "Domain: $($Matches[2])"
}
#explain this _^ 
# (\w) -> means "word characters" (letters.digits,underscore)
# @ -> literal @symbol
# (\w+\.\w+) -> Domain part: \. is escaped dot (literal dot . not wildcard)
# (Matches) - special array storing captured group
# (Matchs[0]) -> FULL  matches 
# (Matches[1]) -> First match 
# (Matches[2]) -> Second capture group


