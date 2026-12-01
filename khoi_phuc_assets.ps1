# Tai lai cac file assets bi mat tu trang Vercel cua ban ve thu muc nay (deptrai).
# Chi tai file nao dang thieu, file da co se giu nguyen.
$base = "https://only-taupe-eight.vercel.app"
$dir  = Split-Path -Parent $MyInvocation.MyCommand.Path

$files = @(
  "assets/img/banner_55842709bdf2.webp",
  "assets/img/avatar_2.png",
  "assets/img/audioImage_0b440956db7b.webp",
  "assets/img/audioImage_86e9783412ac.webp",
  "assets/img/audioImage_2b17a28783f4.webp",
  "assets/img/couple_avatar.jpg",
  "assets/img/partner_avatar.png",
  "assets/img/decoration_crystal_elk.png",
  "assets/img/cursor_d2dc7d9b1f56.webp",
  "assets/img/f_r_a_g_m_e_n_t_s.png",
  "assets/img/activity_star.png",
  "assets/img/heartIcon_ed4826227a7a.webp",
  "assets/discord/emoji_1487781816462213221.webp",
  "assets/discord/decoration_a_58b384fdc89fcf74266ccfa474636337.png",
  "assets/media/audioLink_38ef6e2834b1.mp3",
  "assets/media/audioLink_18bb0505aea4.mp3",
  "assets/media/audioLink_ef1a7a08f097.mp3"
)

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ok = 0; $skip = 0; $fail = @()

foreach ($f in $files) {
  $dest = Join-Path $dir ($f -replace '/', '\')
  if ((Test-Path $dest) -and ((Get-Item $dest).Length -gt 0)) {
    Write-Host "Da co:  $f"; $skip++; continue
  }
  New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
  try {
    Invoke-WebRequest -Uri "$base/$f" -OutFile $dest -UseBasicParsing -ErrorAction Stop
    Write-Host "Da tai: $f" -ForegroundColor Green; $ok++
  } catch {
    Write-Host "LOI:    $f" -ForegroundColor Red
    if (Test-Path $dest) { Remove-Item $dest -Force }
    $fail += $f
  }
}

Write-Host ""
Write-Host "Xong: tai moi $ok file, bo qua $skip file da co, loi $($fail.Count) file."
if ($fail.Count -gt 0) {
  Write-Host "Cac file loi (tai tay bang cach mo $base/<duong dan> tren trinh duyet):"
  $fail | ForEach-Object { Write-Host "  $_" }
}
