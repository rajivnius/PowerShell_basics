function Test-Port {
    param(
        [string]$ip,
        [int]$port
    )
    
    $timeout = 1000  # 1 second
    
    try {
        $tcpClient = New-Object System.Net.Sockets.TcpClient
        $connection = $tcpClient.BeginConnect($ip, $port, $null, $null)
        $wait = $connection.AsyncWaitHandle.WaitOne($timeout, $false)
        
        if (!$wait) {
            $tcpClient.Close()
            Write-Host "Port $port is CLOSED/FILTERED on $ip" -ForegroundColor Red
            return $false
        }
        else {
            $tcpClient.EndConnect($connection)
            $tcpClient.Close()
            Write-Host "Port $port is OPEN on $ip" -ForegroundColor Green
            return $true
        }
    }
    catch {
        Write-Host "Port $port is CLOSED on $ip" -ForegroundColor Red
        return $false
    }
}

Test-Port -ip "127.0.0.1" -port 8080