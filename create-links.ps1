# Ambil data 89 undangan
$data = Import-Csv ".\preview-link.csv"

Write-Host "Total undangan: $($data.Count)"

# Masukkan API key secara aman
$secureKey = Read-Host "Masukkan API Key Short.io" -AsSecureString
$apiKey = [System.Net.NetworkCredential]::new("", $secureKey).Password

# Siapkan 89 link
$links = @(
    foreach ($item in $data) {
        @{
            originalURL = $item.LinkAsli
            path = $item.Alias
            redirectType = 301
        }
    }
)

# Siapkan permintaan ke Short.io
$payload = @{
    domain = "galadinner-fellowship.s.gy"
    allowDuplicates = $false
    links = $links
} | ConvertTo-Json -Depth 6

Write-Host "Mengirim 89 link ke Short.io..."

try {
    $response = Invoke-RestMethod `
        -Uri "https://api.short.io/links/bulk" `
        -Method Post `
        -Headers @{ Authorization = $apiKey } `
        -ContentType "application/json" `
        -Body $payload

    $response | ConvertTo-Json -Depth 10 |
        Set-Content ".\shortio-response.json" -Encoding UTF8

    Write-Host "Respons API berhasil disimpan."
    Write-Host "Silakan kirim hasil yang muncul di terminal."
}
catch {
    Write-Host "Terjadi kesalahan:"
    Write-Host $_.Exception.Message sk_kywEHH2nXndVFKK
}