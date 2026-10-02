# FontXnaBuilder.ps1
# 从 FontInfo 字符信息生成字体 - 支持批量生成和单独生成
# 支持每个字体使用独立的源字体（通过 config.json 中的 sourceFont 字段）
# 支持通过 -ConfigFile 参数指定配置文件
# 如果 configFile 已存在，则直接使用，不再重新生成

param(
    [string]$ConfigFile = "config.json"
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Push-Location $ScriptDir
Set-Location $ScriptDir

function FileExists([string]$path) {
    if ([string]::IsNullOrEmpty($path)) { return $false }
    $fullPath = Join-Path (Get-Location) $path
    return [System.IO.File]::Exists($fullPath)
}

function Get-FullPath([string]$path) {
    if ([string]::IsNullOrEmpty($path)) { return $null }
    return Join-Path (Get-Location) $path
}

$ConfigPath = Join-Path $ScriptDir $ConfigFile
if (-not (Test-Path $ConfigPath)) {
    Write-Host "✗ 配置文件不存在: $ConfigPath" -ForegroundColor Red
    exit 1
}
Write-Host "使用配置文件: $ConfigFile" -ForegroundColor Cyan
$Config = Get-Content $ConfigPath -Encoding UTF8 | ConvertFrom-Json

$fontConfigs = @{}
foreach ($fontName in $Config.fonts.PSObject.Properties.Name) {
    $fontData = $Config.fonts.$fontName
    $normalizedConfigFile = $fontData.configFile -replace '^\./', ''

    # 读取该字体自己的 digitCompensation（如果配置了）
    $fontDigitCompensation = $null
    if ($fontData.PSObject.Properties.Name -contains 'digitCompensation') {
        $fontDigitCompensation = [float]$fontData.digitCompensation
    }

    # 读取该字体自己的 monoDigitWidth（如果配置了）
    $fontMonoDigitWidth = $null
    if ($fontData.PSObject.Properties.Name -contains 'monoDigitWidth') {
        $fontMonoDigitWidth = [float]$fontData.monoDigitWidth
    }

    $fontConfigs[$fontName] = @{
        ConfigFile        = $normalizedConfigFile
        OutputDir         = $fontData.outputDir
        FontFile          = $fontData.fontFile
        TxtFile           = $fontData.txtFile
        Description       = $fontData.description
        CharInfoFile      = $fontData.charInfoFile
        SourceFont        = if ($fontData.PSObject.Properties.Name -contains 'sourceFont') {
                                $fontData.sourceFont
                            } else {
                                $null
                            }
        DigitCompensation = $fontDigitCompensation
        MonoDigitWidth    = $fontMonoDigitWidth
    }
}

$BMFontExe = $Config.global.bmfontExe
$XnaFontRebuilder = $Config.global.xnaFontRebuilder
$GlobalSourceFont = $Config.global.sourceFont
$FontInfoDir = $Config.global.fontInfoDir

# 全局转换参数
$LatinCompensation = $Config.conversion.latinCompensation
$CharSpacing = $Config.conversion.charSpacing
$DigitCompensation = if ($Config.conversion.PSObject.Properties.Name -contains 'digitCompensation') {
    [float]$Config.conversion.digitCompensation
} else {
    0
}
$MonoDigitWidth = if ($Config.conversion.PSObject.Properties.Name -contains 'monoDigitWidth') {
    [float]$Config.conversion.monoDigitWidth
} else {
    0
}
$PunctuationCompensation = if ($Config.conversion.PSObject.Properties.Name -contains 'punctuationCompensation') {
    [float]$Config.conversion.punctuationCompensation
} else {
    0
}

function Test-Environment {
    Write-Host "`n[环境检查]" -ForegroundColor Cyan
    
    $dotnetVersion = dotnet --version 2>$null
    if (-not $dotnetVersion) {
        Write-Host "  ✗ 未检测到 .NET SDK" -ForegroundColor Red
        return $false
    }
    Write-Host "  ✓ .NET SDK $dotnetVersion" -ForegroundColor Green
    
    if (-not (FileExists $BMFontExe)) {
        Write-Host "  ✗ 未找到 bmfont64.com" -ForegroundColor Red
        return $false
    }
    Write-Host "  ✓ bmfont64.com" -ForegroundColor Green
    
    if (-not (FileExists $GlobalSourceFont)) {
        Write-Host "  ✗ 未找到全局源字体: $GlobalSourceFont" -ForegroundColor Red
        return $false
    }
    Write-Host "  ✓ 全局源字体: $GlobalSourceFont" -ForegroundColor Green
    
    if (-not (Test-Path $FontInfoDir -PathType Container)) {
        Write-Host "  ✗ 未找到 FontInfo 目录" -ForegroundColor Red
        return $false
    }
    Write-Host "  ✓ FontInfo 目录" -ForegroundColor Green
    
    if (-not (Test-Path ".\XnaFontRebuilder\XnaFontRebuilder.csproj" -PathType Leaf)) {
        Write-Host "  ✗ 未找到 XnaFontRebuilder 项目" -ForegroundColor Red
        return $false
    }
    Write-Host "  ✓ XnaFontRebuilder 项目" -ForegroundColor Green
    
    return $true
}

function Build-XnaFontRebuilder {
    Write-Host "`n[构建 XnaFontRebuilder]" -ForegroundColor Cyan
    
    if (-not (FileExists $XnaFontRebuilder)) {
        Write-Host "  正在构建..." -ForegroundColor Yellow
        try {
            Push-Location ".\XnaFontRebuilder"
            dotnet build -c Release --no-incremental | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "构建失败" }
            Pop-Location
            Write-Host "  ✓ 构建成功" -ForegroundColor Green
        } catch {
            Write-Host "  ✗ 构建失败: $_" -ForegroundColor Red
            return $false
        }
    } else {
        Write-Host "  ✓ 已存在，跳过构建" -ForegroundColor Green
    }
    return $true
}

function Generate-ConfigFile {
    param(
        [string]$FontName,
        [hashtable]$FontConfig
    )
    
    Write-Host "  [0/3] 生成配置文件..." -ForegroundColor Yellow
    
    if (-not (FileExists $FontConfig.CharInfoFile)) {
        Write-Host "    ✗ 字符信息文件不存在: $($FontConfig.CharInfoFile)" -ForegroundColor Red
        return $false
    }
    
    try {
        if ($FontConfig.SourceFont) {
            $fontSource = $FontConfig.SourceFont
            Write-Host "    使用字体（专属）: $fontSource" -ForegroundColor Gray
        } else {
            $fontSource = $GlobalSourceFont
            Write-Host "    使用字体（全局）: $fontSource" -ForegroundColor Gray
        }

        $targetBmfc = $FontConfig.ConfigFile

        # ── 关键：若目标 bmfc 已存在，保留它原有的 chars= 行（由 build_and_update.py 维护），
        #          只用 --build-cfg-auto 覆盖「字体 + 其它参数」，避免字符集被二进制 txt 冲掉。
        $keepChars = $null
        if (FileExists $targetBmfc) {
            $keepChars = @(Get-Content -LiteralPath $targetBmfc -Encoding UTF8 | Where-Object { $_ -like 'chars=*' })
            if ($keepChars.Count -gt 0) {
                Write-Host "    保留现有 chars= 行: $($keepChars.Count) 行" -ForegroundColor Gray
            } else {
                $keepChars = $null
            }
        }

        # 生成到一个临时文件（拿到新字体/默认参数）
        $tmpBmfc = "$targetBmfc.tmpgen"
        if (FileExists $tmpBmfc) { Remove-Item -LiteralPath $tmpBmfc -Force }

        $cmdArgs = @(
            "`"$XnaFontRebuilder`"",
            "--build-cfg-auto",
            "`"$($FontConfig.CharInfoFile)`"",
            "`"$tmpBmfc`"",
            "`"$fontSource`""
        )
        $cmd = "dotnet " + ($cmdArgs -join " ")
        Invoke-Expression $cmd
        if ($LASTEXITCODE -ne 0) { throw "配置文件生成失败，退出代码: $LASTEXITCODE" }
        if (-not (FileExists $tmpBmfc)) { throw "未找到生成的临时配置文件" }

        if ($null -ne $keepChars) {
            # 用保留的 chars= 行替换临时文件里的 chars=（临时文件里 auto 生成的那份）
            $tmpLines = @(Get-Content -LiteralPath $tmpBmfc -Encoding UTF8 | Where-Object { $_ -notlike 'chars=*' })
            $merged = @()
            $merged += $tmpLines
            $merged += $keepChars

            # 用 UTF8 无 BOM 写回目标（与原文件风格一致）
            $targetAbs = [System.IO.Path]::GetFullPath((Join-Path $ScriptDir $targetBmfc))
            $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
            [System.IO.File]::WriteAllLines($targetAbs, $merged, $utf8NoBom)
            Remove-Item -LiteralPath $tmpBmfc -Force
            Write-Host "    ✓ 已更新字体并保留原字符集: $targetBmfc" -ForegroundColor Green
        } else {
            # 原本不存在 → 直接用生成结果命名目标文件
            if (FileExists $targetBmfc) { Remove-Item -LiteralPath $targetBmfc -Force }
            Move-Item -LiteralPath $tmpBmfc -Destination $targetBmfc -Force
            Write-Host "    ✓ 配置文件生成成功: $targetBmfc" -ForegroundColor Green
        }

        if (-not (FileExists $targetBmfc)) { throw "未找到生成的配置文件" }
        return $true
    } catch {
        Write-Host "    ✗ 失败: $_" -ForegroundColor Red
        return $false
    }
}

function Generate-Font {
    param(
        [string]$FontName,
        [hashtable]$FontConfig
    )
    
    Write-Host "`n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Magenta
    Write-Host "  生成字体: $FontName" -ForegroundColor Cyan
    Write-Host "  描述: $($FontConfig.Description)" -ForegroundColor Gray
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Magenta
    
    $startTime = Get-Date
    
    # 总是走 Generate-ConfigFile：
    #   - bmfc 不存在 → 用 --build-cfg-auto 全量生成（其余 3 个字体即此情况）
    #   - bmfc 已存在 → 保留其 chars=（由 build_and_update.py 维护），仅更新字体
    $configFullPath = $FontConfig.ConfigFile
    if (-not (Generate-ConfigFile -FontName $FontName -FontConfig $FontConfig)) { return $false }
    $configFullPath = $FontConfig.ConfigFile
    if (-not (FileExists $configFullPath)) {
        Write-Host "  ✗ 配置文件生成失败: $configFullPath" -ForegroundColor Red
        return $false
    }
    
    if (-not (Test-Path $FontConfig.OutputDir -PathType Container)) {
        New-Item -ItemType Directory -Path $FontConfig.OutputDir -Force | Out-Null
        Write-Host "  ✓ 创建输出目录: $($FontConfig.OutputDir)" -ForegroundColor Gray
    }

    # ⚠ 关键：生成前清掉该字体的旧产物（.fnt/.txt/*.png）
    #   原因：BMFont 的页命名随页数变化（≤9 页叫 _0，≥10 页叫 _00），
    #   若目录里残留其它配置/其它轮次生成的图集，打包端会优先取两位数命名的旧图，
    #   与新生成的 .txt（另一套页面布局）不匹配 → 游戏里字形错位（"一个字像被多个字挤占"）。
    $staleFiles = @(Get-ChildItem -LiteralPath $FontConfig.OutputDir -File -ErrorAction SilentlyContinue |
                    Where-Object { $_.Name -like "$FontName*" -and $_.Extension -in @('.png', '.fnt', '.txt') })
    if ($staleFiles.Count -gt 0) {
        $staleFiles | Remove-Item -Force -ErrorAction SilentlyContinue
        Write-Host "  ✓ 已清理旧产物 $($staleFiles.Count) 个（防止新旧图集混用）" -ForegroundColor Gray
    }

    $fontPath = Join-Path $FontConfig.OutputDir $FontConfig.FontFile
    $txtPath = Join-Path $FontConfig.OutputDir $FontConfig.TxtFile
    
    Write-Host "  [1/3] 生成 BMFont 文件..." -ForegroundColor Yellow
    try {
        $configAbs = Join-Path (Get-Location) $configFullPath
        $fontAbs = Join-Path (Get-Location) $fontPath
        $process = Start-Process -FilePath $BMFontExe `
            -ArgumentList "-c `"$configAbs`" -o `"$fontAbs`"" `
            -Wait -PassThru -NoNewWindow -WorkingDirectory $ScriptDir
        if ($process.ExitCode -ne 0) { throw "BMFont 生成失败，退出代码: $($process.ExitCode)" }
        if (-not (FileExists $fontPath)) { throw "未找到生成的 .fnt 文件" }
        $pngFiles = Get-ChildItem -Path $FontConfig.OutputDir -Filter "$($FontName)_*.png" -ErrorAction SilentlyContinue
        Write-Host "    ✓ 生成成功，纹理图片: $($pngFiles.Count) 张" -ForegroundColor Green
    } catch {
        Write-Host "    ✗ 失败: $_" -ForegroundColor Red
        return $false
    }
    
    Write-Host "  [2/3] 转换为 TXT 格式..." -ForegroundColor Yellow
    try {
        # 决定该字体使用哪个数字补偿值和等宽宽度
        $actualDigitComp = if ($null -ne $FontConfig.DigitCompensation) {
            $FontConfig.DigitCompensation
        } else {
            $DigitCompensation
        }
        $actualMonoWidth = if ($null -ne $FontConfig.MonoDigitWidth) {
            $FontConfig.MonoDigitWidth
        } else {
            $MonoDigitWidth
        }

        dotnet $XnaFontRebuilder --convert $fontPath $txtPath `
            --latin-compensation $LatinCompensation `
            --char-spacing $CharSpacing `
            --digit-compensation $actualDigitComp `
            --mono-digit-width $actualMonoWidth `
            --punctuation-compensation $PunctuationCompensation
        
        if ($LASTEXITCODE -ne 0) { throw "格式转换失败，退出代码: $LASTEXITCODE" }
        if (-not (FileExists $txtPath)) { throw "未找到生成的 .txt 文件" }
        Write-Host "    ✓ 转换成功（数字补偿: $actualDigitComp, 等宽宽度: $actualMonoWidth, 标点补偿: $PunctuationCompensation）" -ForegroundColor Green
    } catch {
        Write-Host "    ✗ 失败: $_" -ForegroundColor Red
        return $false
    }
    
    Write-Host "  [3/3] 验证输出文件..." -ForegroundColor Yellow
    $fntSize = (Get-Item $fontPath).Length
    $txtSize = (Get-Item $txtPath).Length
    $pngCount = (Get-ChildItem -Path $FontConfig.OutputDir -Filter "*.png").Count
    Write-Host "    ✓ .fnt: $([math]::Round($fntSize/1KB, 2)) KB" -ForegroundColor Green
    Write-Host "    ✓ .txt: $([math]::Round($txtSize/1KB, 2)) KB" -ForegroundColor Green
    Write-Host "    ✓ 纹理: $pngCount 张图片" -ForegroundColor Green
    
    if (FileExists $configFullPath) {
        Write-Host "    ✓ 保留配置文件: $configFullPath" -ForegroundColor Green
    }
    
    $endTime = Get-Date
    $duration = ($endTime - $startTime).TotalSeconds
    Write-Host "  ✅ $FontName 生成完成，耗时: $([math]::Round($duration, 2)) 秒" -ForegroundColor Green
    return $true
}

function Show-AvailableFonts {
    Write-Host "`n可用字体列表:" -ForegroundColor Cyan
    Write-Host ("{0,-15} {1,-30} {2,-20} {3}" -f "名称", "描述", "字符信息文件", "配置文件") -ForegroundColor Gray
    Write-Host ("{0,-15} {1,-30} {2,-20} {3}" -f "----", "----", "--------", "--------") -ForegroundColor Gray
    foreach ($name in $fontConfigs.Keys | Sort-Object) {
        $fontCfg = $fontConfigs[$name]
        $charExists = if (FileExists $fontCfg.CharInfoFile) { "✓" } else { "✗" }
        $cfgExists = if (FileExists $fontCfg.ConfigFile) { "✓" } else { "✗" }
        Write-Host ("{0,-15} {1,-30} {2,-20} {3}" -f $name, $fontCfg.Description, $charExists, $cfgExists)
    }
}

function Show-Help {
    Write-Host @"
╔══════════════════════════════════════════════════════════════╗
║                    字体生成工具 v3.1                         ║
╠══════════════════════════════════════════════════════════════╣
║ 功能: 从 FontInfo 目录的字符信息文件生成字体                 ║
║       自动生成配置文件 -> 调用 BMFont -> 转换为 XNA 格式     ║
║       支持每个字体独立指定源字体（config.json 中 sourceFont）║
║       支持每个字体独立指定数字补偿（digitCompensation）      ║
║       支持每个字体独立指定数字等宽（monoDigitWidth）         ║
║       支持全局标点补偿（punctuationCompensation）            ║
╠══════════════════════════════════════════════════════════════╣
║ 用法:                                                        ║
║   .\FontXnaBuilder.ps1 [参数]                                ║
╠══════════════════════════════════════════════════════════════╣
║ 参数:                                                        ║
║   无参数           - 生成所有字体                            ║
║   -List           - 列出所有可用字体                         ║
║   -Help           - 显示此帮助信息                           ║
║   -Font <名称>    - 生成指定字体                             ║
║   -Rebuild        - 强制重新构建 XnaFontRebuilder            ║
╠══════════════════════════════════════════════════════════════╣
║ 示例:                                                        ║
║   .\FontXnaBuilder.ps1                    # 生成所有字体     ║
║   .\FontXnaBuilder.ps1 -List              # 列出所有字体     ║
║   .\FontXnaBuilder.ps1 -Font Item_Stack   # 生成单个字体     ║
║   .\FontXnaBuilder.ps1 -Rebuild           # 重新构建并生成   ║
╚══════════════════════════════════════════════════════════════╝
"@
}

function Main {
    param(
        [switch]$List,
        [switch]$Help,
        [string]$Font,
        [switch]$Rebuild
    )
    
    if ($Help) { Show-Help; return }
    if ($List) { Show-AvailableFonts; return }
    
    Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                    字体批量生成工具 v3.1                      ║" -ForegroundColor Cyan
    Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host "开始时间: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Yellow
    
    if (-not (Test-Environment)) {
        Write-Host "`n❌ 环境检查失败，请解决上述问题后重试" -ForegroundColor Red
        exit 1
    }
    
    if ($Rebuild) {
        Write-Host "`n[强制重新构建]" -ForegroundColor Yellow
        if (FileExists $XnaFontRebuilder) { Remove-Item $XnaFontRebuilder -Force }
    }
    
    if (-not (Build-XnaFontRebuilder)) {
        Write-Host "`n❌ XnaFontRebuilder 构建失败" -ForegroundColor Red
        exit 1
    }
    
    $fontsToGenerate = @{}
    if ($Font) {
        if ($fontConfigs.ContainsKey($Font)) {
            $fontsToGenerate[$Font] = $fontConfigs[$Font]
            Write-Host "`n🎯 目标字体: $Font" -ForegroundColor Cyan
        } else {
            Write-Host "`n❌ 未知字体: $Font" -ForegroundColor Red
            Write-Host "可用字体: $($fontConfigs.Keys -join ', ')" -ForegroundColor Yellow
            exit 1
        }
    } else {
        $fontsToGenerate = $fontConfigs
        Write-Host "`n🎯 目标: 生成所有字体 ($($fontConfigs.Count) 个)" -ForegroundColor Cyan
    }

    Write-Host "`n[检索现有配置文件状态]" -ForegroundColor Cyan
    Write-Host "  当前工作目录: $(Get-Location)" -ForegroundColor Gray
    $configStatus = @{}
    $missingCount = 0
    foreach ($name in $fontsToGenerate.Keys | Sort-Object) {
        $cfgPath = $fontsToGenerate[$name].ConfigFile
        $fullPath = Get-FullPath $cfgPath
        $exists = FileExists $cfgPath
        $existsTestPath = Test-Path $cfgPath
        Write-Host "  检查 $name :" -ForegroundColor Gray
        Write-Host "    相对路径: $cfgPath" -ForegroundColor Gray
        Write-Host "    绝对路径: $fullPath" -ForegroundColor Gray
        Write-Host "    Test-Path 结果: $existsTestPath" -ForegroundColor Gray
        Write-Host "    FileExists 结果: $exists" -ForegroundColor Gray
        $statusText = if ($exists) { "存在" } else { "缺失" }
        $color = if ($exists) { "Green" } else { "Yellow" }
        Write-Host "  总结: $name : $statusText" -ForegroundColor $color
        $configStatus[$name] = $exists
        if (-not $exists) { $missingCount++ }
    }
    if ($missingCount -gt 0) {
        Write-Host "  提示：共 $missingCount 个配置文件缺失，将在生成时自动创建。" -ForegroundColor Yellow
    } else {
        Write-Host "  所有配置文件均已存在，将直接使用。" -ForegroundColor Green
    }
    Write-Host ""
    
    $successList = @()
    $failList = @()
    $totalStart = Get-Date
    
    foreach ($name in $fontsToGenerate.Keys | Sort-Object) {
        $result = Generate-Font -FontName $name -FontConfig $fontsToGenerate[$name]
        if ($result) { $successList += $name } else { $failList += $name }
    }
    
    $totalEnd = Get-Date
    $totalDuration = ($totalEnd - $totalStart).TotalSeconds
    
    Write-Host "`n╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                        执行结果汇总                           ║" -ForegroundColor Cyan
    Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host "完成时间: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Yellow
    Write-Host "总耗时: $([math]::Round($totalDuration, 2)) 秒" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "✅ 成功: $($successList.Count) 个" -ForegroundColor Green
    if ($successList.Count -gt 0) {
        foreach ($name in $successList) {
            $outputDir = $fontConfigs[$name].OutputDir
            Write-Host "   • $name -> $outputDir" -ForegroundColor Gray
        }
    }
    
    if ($failList.Count -gt 0) {
        Write-Host "`n❌ 失败: $($failList.Count) 个" -ForegroundColor Red
        foreach ($name in $failList) { Write-Host "   • $name" -ForegroundColor Red }
    }
    
    Write-Host ""
    if ($failList.Count -eq 0) {
        Write-Host "🎉 所有字体生成成功！" -ForegroundColor Green
        exit 0
    } else {
        Write-Host "⚠️  部分字体生成失败，请检查上述错误信息" -ForegroundColor Yellow
        exit 1
    }
}

Main @args
Pop-Location