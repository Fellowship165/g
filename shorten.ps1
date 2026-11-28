

$names = @(
"IbuNurkhasa",
"IbuNovita",
"IbuNia",
"IbuAde",
"IbuRini",
"IbuHesty",
"IbuAnita",
"IbuNurhayati",
"IbuManilla",
"BpkGusti",
"PTKalimantan",
"BpkAhmad",
"IbuRenny",
"BpkAditya",
"BpkDana",
"BpkWahyu",
"IbuAndintya",
"IbuCut",
"IbuDina",
"IbuRahayu",
"IbuEndang",
"IbuUli",
"CoachWinan",
"BundaYulie",
"CoachAni",
"BundaLina",
"IbuDjulaeti",
"BpkAri",
"IbuAnna",
"BpkRozainbahri",
"IbuIka",
"BpkHilman",
"BpkReza",
"BKI",
"BpkZarhan",
"BpkAria",
"IbuLinda",
"CoachTriyanto",
"BpkSyahrani",
"BpkIsmail",
"BpkSuwignyo",
"BpkHairuzzaman",
"BpkBudi",
"BpkMusa",
"CoachLinda",
"IbuRita",
"BpkEdi",
"IbuSuhailey",
"BpkIndra",
"BpkYoke",
"BpkAugi",
"BpkWidhi",
"IbuDebong",
"IbuYundriati",
"IbuVestita",
"BpkEdwin",
"KomunitasWanita",
"PemkotBanjarmasin",
"PemkabBoneBolango",
"PemkabGowa",
"BpkNanan",
"FDCClinic",
"Arsynergy",
"IbuIllmilda",
"IbuIra",
"BpkSumardjono",
"IbuNursia",
"BpkSuwignyo",
"CoachAni",
"CoachDewi",
"CoachNurbaeti",
"BundaLesje",
"IbuLea",
"IbuYulie",
"CoachWinan",
"CoachLinda",
"IbuDiana",
"IbuHijrah",
"IbuSyamsiah",
"BpkAde",
"BpkIndrajaya",
"IbuMarina",
"IbuRiva",
"BpkTeuku",
"BpkTwiridjo",
"SurveyorIndonesia",
"Sucofindo",
"OmaAnna",
"MamaEtty"
)


$files = Get-ChildItem -Filter "*.html" -File |
    Where-Object { $_.Name -match '^\d{2}-.*\.html$' } |
    Sort-Object Name

if ($files.Count -ne 89 -or $names.Count -ne 89) {
    Write-Host "Jumlah file atau nama tidak cocok. Proses dibatalkan." -ForegroundColor Red
    exit
}

$used = @{}
$preview = @()

for ($i = 0; $i -lt 89; $i++) {
    $alias = $names[$i] -replace '[^a-zA-Z0-9]', ''

    if ($alias.Length -lt 5) {
        $alias = "Undangan$alias"
    }

    if ($alias.Length -gt 30) {
        $alias = $alias.Substring(0, 30)
    }

    $base = $alias
    $suffix = $i + 1

    while ($used.ContainsKey($alias)) {
        $ending = "$suffix"
        $alias = $base.Substring(0, [Math]::Min($base.Length, 30 - $ending.Length)) + $ending
        $suffix++
    }

    $used[$alias] = $true

    $preview += [PSCustomObject]@{
        Nomor = $i + 1
        Nama = $names[$i]
        Alias = $alias
        LinkPendek = "https://v.gd/$alias"
        LinkAsli = "https://fellowship165.github.io/g/$($files[$i].Name)"
    }
}

$preview | Export-Csv ".\preview-link.csv" -NoTypeInformation -Encoding UTF8

$preview | Format-Table Nomor, Nama, Alias -AutoSize

Write-Host ""
Write-Host "BERHASIL! Daftar pemeriksaan tersimpan di preview-link.csv" -ForegroundColor Green
Write-Host "Belum ada link pendek yang dibuat." -ForegroundColor Yellow
$test = Invoke-RestMethod -Uri "https://v.gd/create.php?format=simple&url=https%3A%2F%2Ffellowship165.github.io%2Fg%2F01-nurkhasa-siregar.html&shorturl=IbuNurkhasa"

Write-Host "Hasil tes: $test"