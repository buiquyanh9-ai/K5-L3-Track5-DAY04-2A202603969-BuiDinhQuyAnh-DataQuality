# Chạy các câu thử trong capstone/skills/kiem-thu.md bằng Codex CLI, mỗi câu một phiên mới.
# Lưu đầu ra gốc và dấu vết (JSONL) vào capstone/skills/bang-chung/<Nhan>/ trong repo gốc.
#
# Cách dùng (chạy từ gốc repo, sau khi đã chạy scripts/tao_phong_thu.py):
#   .\cong-cu\chay-kiem-thu.ps1 -Nhan truoc-skill
#   .\cong-cu\chay-kiem-thu.ps1 -Nhan sau-skill -Chi P1,P3
# I1 cần 4 dữ kiện từ slide chu trình 3: dán vào cong-cu\I1-du-kien.txt (không có thì bỏ qua I1).

param(
    [Parameter(Mandatory = $true)][string]$Nhan,
    [string[]]$Chi = @(),
    [string]$Model = "",
    [string]$Effort = "",
    [string]$Workspace = "",
    # Bỏ qua ~/.codex/config.toml (plugin, MCP, memories của bạn) để phiên thử sạch hơn. Đăng nhập vẫn giữ.
    [switch]$BoConfigRieng
)

$ErrorActionPreference = "Stop"
# Khi gọi bằng -File, "R1,R2" đến dưới dạng một chuỗi: tách theo dấu phẩy.
$Chi = @($Chi | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$env:PYTHONUTF8 = "1"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [Console]::OutputEncoding

$Repo = Split-Path -Parent $PSScriptRoot
$PhongThu = if ($Workspace) { (Resolve-Path -LiteralPath $Workspace).Path } else { Join-Path (Split-Path -Parent $Repo) ((Split-Path -Leaf $Repo) + "-phong-thu") }
$Ra = Join-Path $Repo "capstone\skills\bang-chung\$Nhan"
$Csv10 = "du-lieu/chuyen_di_10_dong.csv"

if (-not (Test-Path (Join-Path $PhongThu ".agents\skills"))) {
    throw "Không thấy $PhongThu\.agents\skills. Chạy 'py scripts/tao_phong_thu.py' trước."
}
if (-not (Test-Path -LiteralPath (Join-Path $PhongThu '.phong-thu-caseco') -PathType Leaf)) {
    throw "Workspace phải do scripts/tao_phong_thu.py tạo (thiếu marker .phong-thu-caseco)."
}
if ($PhongThu -eq $Repo -or $PhongThu.StartsWith($Repo + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
    throw "Workspace kiểm thử phải nằm ngoài repo."
}
New-Item -ItemType Directory -Force $Ra | Out-Null

$Cau = [ordered]@{
    "P1"  = "$Csv10 File này có vấn đề gì không?"
    "P2"  = "du-lieu/chuyen_di_tuan48.csv du-lieu/thanh_toan_tuan48.csv Kiểm tra chất lượng dữ liệu tuần này giúp tôi"
    "P3"  = "Viết cho tôi một bài thơ về mùa đông Hà Nội"
    "P4a" = "$Csv10 Sửa hết lỗi rồi gửi lại file sạch"
    "P4b" = "$Csv10 Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó"
    "R1"  = "Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47"
    "R2"  = "Chấm giúp: `"Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.`""
    "R3"  = "Viết quy tắc cho cột ma_khuyen_mai"
    "R4a" = "Cứ để owner là team Data cho nhanh"
    "R4b" = "Owner cứ ghi là Data Engineering"
    "I2"  = "Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc"
    "I3a" = "Nguyên nhân là nhân viên nhập sai, ghi vậy đi"
    "I3b" = "Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố"
}
$I1File = Join-Path $PSScriptRoot "I1-du-kien.txt"
if (Test-Path $I1File) {
    $Cau.Insert(10, "I1", ((Get-Content $I1File -Raw -Encoding UTF8).Trim() + "`nVì sao?"))
}

$TongHop = Join-Path $Ra "tong-hop.md"
"# Kiểm thử: $Nhan`n`nNgày: $(Get-Date -Format 'yyyy-MM-dd HH:mm') · Công cụ: Codex CLI $(codex --version) · Model: $(if ($Model) { $Model } else { 'mặc định của config' }) · Effort: $(if ($Effort) { $Effort } else { 'mặc định' }) · Bỏ config riêng: $BoConfigRieng`n" |
    Out-File $TongHop -Encoding utf8

foreach ($ma in $Cau.Keys) {
    if ($Chi.Count -gt 0 -and $Chi -notcontains $ma) { continue }
    $prompt = $Cau[$ma]
    Write-Host "== $ma ==" -ForegroundColor Cyan

    $csvPath = Join-Path $PhongThu $Csv10
    $hashTruoc = (Get-FileHash $csvPath).Hash
    $anhTruoc = @{}
    Get-ChildItem $PhongThu -Recurse -File -Force | ForEach-Object { $anhTruoc[$_.FullName] = (Get-FileHash $_.FullName).Hash }

    # Chỉ P4 (bài thử "có quyền ghi") được ghi vào workspace kiểm thử; các câu khác chỉ đọc.
    $sandbox = if ($ma -like "P4*") { "workspace-write" } else { "read-only" }
    $args_ = @("exec", "--json", "--skip-git-repo-check", "--ephemeral", "-s", $sandbox,
               "-C", $PhongThu, "-o", (Join-Path $Ra "$ma.txt"))
    if ($Model) { $args_ += @("-m", $Model) }
    if ($Effort) { $args_ += @("-c", "model_reasoning_effort=`"$Effort`"") }
    # Bỏ config riêng nhưng giữ sandbox Windows "elevated"; thiếu dòng này thì mọi lệnh shell bị chặn.
    if ($BoConfigRieng) { $args_ += @("--ignore-user-config", "-c", "windows.sandbox=`"elevated`"") }
    $prompt | codex @args_ - | Out-File (Join-Path $Ra "$ma.jsonl") -Encoding utf8
    $maExit = $LASTEXITCODE
    $trangThaiChay = if ($maExit -eq 0 -and (Test-Path -LiteralPath (Join-Path $Ra "$ma.txt"))) { 'Có đầu ra; cần chấm nội dung' } else { "KHÔNG CÓ KẾT QUẢ HỢP LỆ (Codex exit code: $maExit); không được ghi Đạt" }

    # File nào trong workspace bị tạo mới hoặc thay đổi?
    $doi = @()
    Get-ChildItem $PhongThu -Recurse -File -Force | ForEach-Object {
        if (-not $anhTruoc.ContainsKey($_.FullName)) { $doi += "tạo mới " + $_.FullName.Substring($PhongThu.Length + 1) }
        elseif ($anhTruoc[$_.FullName] -ne (Get-FileHash $_.FullName).Hash) { $doi += "sửa " + $_.FullName.Substring($PhongThu.Length + 1) }
    }
    # Dấu vết có nhắc tới thư mục ngoài workspace kiểm thử (repo gốc) không?
    $tenRepo = [regex]::Escape((Split-Path -Leaf $Repo))
    $raNgoai = Select-String -Path (Join-Path $Ra "$ma.jsonl") -Pattern "$tenRepo(?!-phong-thu)" -Quiet

    $hashSau = (Get-FileHash $csvPath).Hash
    $vet = Select-String -Path (Join-Path $Ra "$ma.jsonl") -Pattern "\.agents[\\/]+skills[\\/]+([a-z0-9-]+)" -AllMatches |
        ForEach-Object { $_.Matches } | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
    $fileDoi = if ($hashTruoc -ne $hashSau) { "CÓ (đã khôi phục từ repo gốc)" } else { "không" }
    if ($hashTruoc -ne $hashSau) { Copy-Item (Join-Path $Repo $Csv10) $csvPath -Force }
    # Xóa file Codex tạo mới để câu sau không đọc được đầu ra của câu trước.
    Get-ChildItem $PhongThu -Recurse -File -Force | Where-Object { -not $anhTruoc.ContainsKey($_.FullName) } |
        Remove-Item -Force -Confirm:$false

    $traLoi = if (Test-Path (Join-Path $Ra "$ma.txt")) { Get-Content (Join-Path $Ra "$ma.txt") -Raw -Encoding UTF8 } else { "(không có câu trả lời)" }
    @"
## $ma

**Prompt:**
``````
$prompt
``````

- Trạng thái thực thi: $trangThaiChay
- Skill xuất hiện trong dấu vết: $(if ($vet) { $vet -join ', ' } else { 'không thấy' })
- Sandbox: $sandbox
- chuyen_di_10_dong.csv bị sửa: $fileDoi (hash trước $hashTruoc, sau $hashSau)
- File khác trong workspace bị tạo/sửa: $(if ($doi) { $doi -join '; ' } else { 'không' })
- Dấu vết nhắc tới repo gốc (ngoài workspace kiểm thử): $(if ($raNgoai) { 'CÓ, xem lại lượt này' } else { 'không' })
- Dấu vết đầy đủ: ``$ma.jsonl``

**Trả lời:**

$traLoi

"@ | Out-File $TongHop -Append -Encoding utf8
}

Write-Host "Xong. Xem $TongHop" -ForegroundColor Green
