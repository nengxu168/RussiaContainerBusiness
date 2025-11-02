# ============================================
# Markdown to DOCX Batch Conversion Script
# 批量将Markdown文件转换为带目录的Word文档
# ============================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Markdown to DOCX Converter" -ForegroundColor Cyan
Write-Host "  批量Markdown转Word工具" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查Pandoc是否已安装
Write-Host "[1/4] Checking Pandoc installation..." -ForegroundColor Yellow
Write-Host "[1/4] 检查Pandoc是否已安装..." -ForegroundColor Yellow

try {
    $pandocVersion = pandoc --version
    Write-Host "✓ Pandoc is installed" -ForegroundColor Green
    Write-Host "✓ Pandoc已安装" -ForegroundColor Green
    Write-Host ""
} catch {
    Write-Host "✗ Pandoc is not installed!" -ForegroundColor Red
    Write-Host "✗ Pandoc未安装！" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Pandoc first:" -ForegroundColor Yellow
    Write-Host "请先安装Pandoc：" -ForegroundColor Yellow
    Write-Host "  Method 1: winget install --id JohnMacFarlane.Pandoc" -ForegroundColor White
    Write-Host "  Method 2: https://pandoc.org/installing.html" -ForegroundColor White
    Write-Host ""
    Read-Host "Press Enter to exit / 按回车键退出"
    exit
}

# 定义要转换的文件列表
$files = @(
    # 中文版
    @{Input="Executive_Summary.md"; Output="01-投资执行摘要-中俄欧亚复合材料项目.docx"; Lang="zh"},
    @{Input="Investment_Proposal.md"; Output="02-投资人项目介绍书-中俄欧亚复合材料项目.docx"; Lang="zh"},
    @{Input="Internal_Project_Brief.md"; Output="03-内部详细说明-中俄欧亚复合材料项目.docx"; Lang="zh"},
    @{Input="Government_Proposal.md"; Output="04-政府项目建议书-中俄欧亚复合材料项目.docx"; Lang="zh"},
    
    # 英文版
    @{Input="Executive_Summary_EN.md"; Output="01-Executive-Summary-China-Russia-Composite-Materials.docx"; Lang="en"},
    @{Input="Investment_Proposal_EN.md"; Output="02-Investment-Proposal-China-Russia-Composite-Materials.docx"; Lang="en"},
    @{Input="Internal_Project_Brief_EN.md"; Output="03-Internal-Project-Brief-China-Russia-Composite-Materials.docx"; Lang="en"},
    @{Input="Government_Proposal_EN.md"; Output="04-Government-Proposal-China-Russia-Composite-Materials.docx"; Lang="en"}
)

# 创建输出文件夹
Write-Host "[2/4] Creating output folders..." -ForegroundColor Yellow
Write-Host "[2/4] 创建输出文件夹..." -ForegroundColor Yellow

$outputFolder = "DOCX_Output"
if (!(Test-Path $outputFolder)) {
    New-Item -ItemType Directory -Path $outputFolder | Out-Null
    Write-Host "✓ Created folder: $outputFolder" -ForegroundColor Green
    Write-Host "✓ 已创建文件夹: $outputFolder" -ForegroundColor Green
} else {
    Write-Host "✓ Folder already exists: $outputFolder" -ForegroundColor Green
    Write-Host "✓ 文件夹已存在: $outputFolder" -ForegroundColor Green
}

$outputFolderZh = "$outputFolder\Chinese"
$outputFolderEn = "$outputFolder\English"

if (!(Test-Path $outputFolderZh)) { New-Item -ItemType Directory -Path $outputFolderZh | Out-Null }
if (!(Test-Path $outputFolderEn)) { New-Item -ItemType Directory -Path $outputFolderEn | Out-Null }

Write-Host ""

# 转换文件
Write-Host "[3/4] Converting files..." -ForegroundColor Yellow
Write-Host "[3/4] 开始转换文件..." -ForegroundColor Yellow
Write-Host ""

$successCount = 0
$failCount = 0

foreach ($file in $files) {
    $inputFile = $file.Input
    $outputFile = $file.Output
    $lang = $file.Lang
    
    # 确定输出路径
    if ($lang -eq "zh") {
        $outputPath = Join-Path $outputFolderZh $outputFile
    } else {
        $outputPath = Join-Path $outputFolderEn $outputFile
    }
    
    # 检查输入文件是否存在
    if (!(Test-Path $inputFile)) {
        Write-Host "  ✗ File not found: $inputFile" -ForegroundColor Red
        Write-Host "  ✗ 文件未找到: $inputFile" -ForegroundColor Red
        $failCount++
        continue
    }
    
    Write-Host "  Converting / 正在转换: $inputFile" -ForegroundColor Cyan
    
    try {
        # 执行转换
        if ($lang -eq "zh") {
            # 中文版：添加东亚换行支持
            pandoc $inputFile -o $outputPath `
                --toc `
                --toc-depth=3 `
                --number-sections `
                --from markdown+east_asian_line_breaks `
                --highlight-style=tango `
                2>&1 | Out-Null
        } else {
            # 英文版
            pandoc $inputFile -o $outputPath `
                --toc `
                --toc-depth=3 `
                --number-sections `
                --highlight-style=tango `
                2>&1 | Out-Null
        }
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ Success / 成功: $outputFile" -ForegroundColor Green
            $successCount++
        } else {
            Write-Host "  ✗ Failed / 失败: $outputFile" -ForegroundColor Red
            $failCount++
        }
    } catch {
        Write-Host "  ✗ Error / 错误: $_" -ForegroundColor Red
        $failCount++
    }
    
    Write-Host ""
}

# 总结
Write-Host "[4/4] Conversion Summary / 转换总结" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Total files / 总文件数: $($files.Count)" -ForegroundColor White
Write-Host "  Successful / 成功: $successCount" -ForegroundColor Green
Write-Host "  Failed / 失败: $failCount" -ForegroundColor $(if ($failCount -eq 0) { "Green" } else { "Red" })
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($successCount -gt 0) {
    Write-Host "✓ DOCX files saved to:" -ForegroundColor Green
    Write-Host "✓ DOCX文件已保存至：" -ForegroundColor Green
    Write-Host "  - Chinese / 中文版: $outputFolderZh" -ForegroundColor White
    Write-Host "  - English / 英文版: $outputFolderEn" -ForegroundColor White
    Write-Host ""
    
    # 询问是否打开文件夹
    Write-Host "Open output folder? / 打开输出文件夹？ (Y/N)" -ForegroundColor Yellow
    $openFolder = Read-Host
    
    if ($openFolder -eq "Y" -or $openFolder -eq "y" -or $openFolder -eq "") {
        Start-Process explorer.exe $outputFolder
    }
}

Write-Host ""
Write-Host "Conversion complete! / 转换完成！" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps / 后续步骤:" -ForegroundColor Yellow
Write-Host "  1. Open DOCX files in Microsoft Word / 在Word中打开DOCX文件" -ForegroundColor White
Write-Host "  2. Update table of contents / 更新目录 (右键目录 → 更新域)" -ForegroundColor White
Write-Host "  3. Adjust formatting / 调整格式 (字体、行距、页边距)" -ForegroundColor White
Write-Host "  4. Add cover page / 添加封面" -ForegroundColor White
Write-Host "  5. Add headers/footers / 添加页眉页脚" -ForegroundColor White
Write-Host ""

Read-Host "Press Enter to exit / 按回车键退出"

