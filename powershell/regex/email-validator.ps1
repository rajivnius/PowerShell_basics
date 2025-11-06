# PROGRAM 1: EMAIL VALIDATOR
# Ye program check karega ki email sahi format mein hai ya nahi

Write-Host "========== EMAIL VALIDATOR ==========" -ForegroundColor Green

# Email list jo test karenge
$emails = @(
    "john@example.com",
    "jane.smith@company.co.uk",
    "invalid.email@",
    "no-at-sign.com",
    "user@domain.com"
)

# Regex pattern: email ka sahi format
# \w+ = ek ya zyada word characters (letters, digits, underscore)
# @ = literal @ symbol
# \w+ = domain name
# \. = literal dot
# \w+ = extension (.com, .org, etc)
$emailPattern = "^\w+@\w+\.\w+$"

Write-Host "`nTesting emails:`n"

# Har email ko check karo
foreach ($email in $emails) {
    if ($email -match $emailPattern) {
        Write-Host "✓ VALID: $email" -ForegroundColor Green
    } else {
        Write-Host "✗ INVALID: $email" -ForegroundColor Red
    }
}

Write-Host "`n"
