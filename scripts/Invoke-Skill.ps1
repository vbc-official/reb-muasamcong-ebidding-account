<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-muasamcong-ebidding-account.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-muasamcong-ebidding-account'
)

$ErrorActionPreference = 'Stop'
$SkillId = '339'
$SkillSlug = 'reb-muasamcong-ebidding-account'
$RepoUrl = 'https://github.com/vbc-official/reb-muasamcong-ebidding-account.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin pháp lý doanh nghiệp'; Detail = 'Giấy chứng nhận đăng ký doanh nghiệp (Mã số thuế), CCCD của Người đại diện theo pháp luật và Đơn đăng ký tham gia Hệ thống.' },
    @{ Field = 'Chứng thư số (USB Token)'; Detail = 'Chữ ký số công cộng của tổ chức còn hiệu lực, cài đặt driver và phần mềm ký số (Agent) tương thích trình duyệt.' },
    @{ Field = 'Hồ sơ năng lực cập nhật lên Hệ thống'; Detail = 'Báo cáo tài chính đã kiểm toán/nộp thuế 3 năm gần nhất, danh sách hợp đồng tương tự, nhân sự chủ chốt và thiết bị thi công.' },
    @{ Field = 'Cơ cấu phân quyền nội bộ'; Detail = 'Danh sách tài khoản nghiệp vụ (chuyên viên đấu thầu, kế toán, lãnh đạo duyệt ký nộp E-HSDT) và email nhận thông báo.' }
)
$Checklist = @(
    'Hồ sơ đăng ký/cập nhật tài khoản nhà thầu hoàn chỉnh trên muasamcong.mpi.gov.vn.',
    'Bảng kê khai dữ liệu năng lực chuẩn (BCTC, Hợp đồng tương tự, Nhân sự, Thiết bị) đồng bộ với hệ thống.',
    'Quy chế nội bộ quản lý USB Token, phân quyền tài khoản nghiệp vụ và bảo mật mật khẩu.',
    'Lịch nhắc hạn gia hạn phí duy trì tài khoản và gia hạn chứng thư số hàng năm.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Đăng ký và quản trị tài khoản nhà thầu trên Hệ thống mạng đấu thầu quốc gia'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
