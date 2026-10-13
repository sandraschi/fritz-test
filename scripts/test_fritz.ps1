$body = @{
    jsonrpc = "2.0"
    method = "tools/call"
    params = @{
        name = "identity_whoami"
        arguments = @{}
    }
    id = 1
} | ConvertTo-Json
$r = Invoke-RestMethod -Uri "http://127.0.0.1:10996/mcp" -Method Post -Body $body -ContentType "application/json"
$r.result.content[0].text
