<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-circular-economy-byproduct.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-circular-economy-byproduct'
)

$ErrorActionPreference = 'Stop'
$SkillId = '395'
$SkillSlug = 'agr-circular-economy-byproduct'
$RepoUrl = 'https://github.com/vbc-official/agr-circular-economy-byproduct.git'

$RequiredInputs = @(
    @{ Field = 'Loại & khối lượng phụ phẩm'; Detail = 'Nguồn nguyên liệu sẵn có (phân bò/lợn/gà, rơm rạ, vỏ cà phê, mùn cưa, bùn mía...), sản lượng tấn/tháng và độ ẩm ban đầu.' },
    @{ Field = 'Mục đích sử dụng đầu ra'; Detail = 'Tự sử dụng bón cho vườn của trang trại/xã viên nội bộ hay đóng bao bán thương mại ra thị trường.' },
    @{ Field = 'Mặt bằng & thiết bị hiện có'; Detail = 'Diện tích sân ủ có mái che, máy băm nghiền, máy đảo trộn, chế phẩm vi sinh (Trichoderma, EM...) và nguồn nước.' },
    @{ Field = 'Chi phí xử lý hiện tại'; Detail = 'Chi phí thuê chở đổ bỏ chất thải hoặc tiền mua phân bón hóa học/hữu cơ hàng năm để tính hiệu quả thay thế.' }
)
$Checklist = @(
    'Bảng tính công thức phối trộn nguyên liệu đạt tỷ lệ C/N = 25-30 và độ ẩm 50-60%',
    'Quy trình ủ phân hữu cơ hiếu khí 45-60 ngày và biểu mẫu theo dõi nhiệt độ đống ủ',
    'Bảng đối chiếu chỉ tiêu chất lượng theo QCVN 01-189:2019/BNNPTNT',
    'Checklist phân biệt nghĩa vụ pháp lý giữa dùng nội bộ và bán thương mại'
)

$WorkflowSteps = @(
    @{ Step = 'Phân loại dòng phụ phẩm và thiết kế sơ đồ tuần hoàn khép kín'; Actions = @('Phân nhóm phụ phẩm giàu Carbon (C) như rơm rạ, trấu, vỏ cà phê, mùn cưa với nhóm giàu Nitơ (N) như phân gia súc/gia cầm, bã đậu, thân cây họ đậu.', 'Lập sơ đồ cân bằng vật chất: đầu vào phụ phẩm (tấn) -> hao hụt bay hơi nước/CO2 trong quá trình ủ (~35-45%) -> sản lượng phân hữu cơ thành phẩm.') },
    @{ Step = 'Tính toán công thức phối trộn chuẩn (Tỷ lệ C/N và Độ ẩm)'; Actions = @('Phối trộn nguyên liệu giàu C và giàu N để đưa tỷ lệ Carbon/Nitơ (C/N) ban đầu về mức tối ưu 25:1 đến 30:1.', 'Điều chỉnh độ ẩm đống ủ đạt 50-60% (kiểm tra nhanh bằng cách nắm chặt hỗn hợp trong lòng bàn tay thấy rỉ nước kẽ tay nhưng không nhỏ giọt) và bổ sung chế phẩm vi sinh phân giải xenlulo.') },
    @{ Step = 'Vận hành quy trình ủ hiếu khí và kiểm soát nhiệt độ diệt mầm bệnh'; Actions = @('Đánh luống cao 1.2 - 1.5m dưới mái che (nền chống thấm có rãnh thu nước rỉ để tưới tuần hoàn lại đống ủ).', 'Theo dõi nhiệt độ tâm đống ủ: duy trì giai đoạn ưa nhiệt 55 - 65 độ C trong ít nhất 5-7 ngày để tiêu diệt hạt cỏ dại và vi khuẩn gây bệnh (E.coli, Salmonella); đảo trộn định kỳ 7-10 ngày/lần để cấp oxy.') },
    @{ Step = 'Đánh giá độ hoai mục và kiểm nghiệm chất lượng theo QCVN 01-189:2019'; Actions = @('Kiểm tra phân thành phẩm sau 45-60 ngày: màu nâu đen, tơi xốp, mùi đất tự nhiên (không còn mùi hôi amoniac), nhiệt độ hạ về bằng nhiệt độ môi trường.', 'Lấy mẫu phân tích các chỉ tiêu bắt buộc theo QCVN 01-189:2019/BNNPTNT (Chất hữu cơ >= 15-20%, tỷ lệ C/N <= 12, độ ẩm, kim loại nặng As/Cd/Pb/Hg và vi sinh vật gây hại).') },
    @{ Step = 'Hoàn thiện pháp lý (nếu thương mại hóa) và tính toán lợi ích kinh tế - carbon'; Actions = @('Nếu chỉ dùng nội bộ trang trại không cần xin phép lưu hành phân bón; nếu đóng bao bán thương mại ra ngoài, bắt buộc làm thủ tục xin Quyết định công nhận phân bón lưu hành tại Cục Bảo vệ thực vật và Giấy chứng nhận đủ điều kiện sản xuất phân bón.', 'Tính toán tổng chi phí tiết kiệm được từ việc thay thế phân bón mua ngoài và giảm phát thải khí metan (CH4) so với việc ủ đống kỵ khí hoặc đốt rơm rạ.') }
)
$Rules = @(
    'Tỷ lệ phối trộn C/N tối ưu: `25 <= C/N <= 30`. Nếu C/N quá cao (>40, nhiều rơm/trấu), vi sinh vật thiếu đạm nên phân hủy rất chậm; nếu C/N quá thấp (<15, quá nhiều phân gà/lợn), đạm bị thất thoát thành khí NH3 gây mùi hôi thối.',
    'Độ ẩm đống ủ chuẩn: 50% - 60%. Dưới 40% vi sinh vật ngừng hoạt động; trên 70% gây thiếu khí (yếm khí) sinh mùi thối và phát thải khí nhà kính CH4.',
    'Ranh giới pháp lý Luật Trồng trọt 2018: Sản xuất phân bón hữu cơ chỉ để sử dụng nội bộ không nhằm mục đích thương mại được miễn thủ tục công nhận lưu hành, nhưng vẫn phải đảm bảo không gây ô nhiễm môi trường xung quanh.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Mô hình kinh tế tuần hoàn tái chế phụ phẩm nông nghiệp thành phân hữu cơ'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
