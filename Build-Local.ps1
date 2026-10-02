<#
================================================================
  Terraria 汉化工程 · 本地一键构建脚本（本地化适配版）
================================================================
  作用：在本机 Windows 上完整复刻 GitHub Actions 的构建流程，
        不再依赖云端 workflow，构建结果只在本地产出。

      [1/6] 校验 Localization/*.json 格式
      [2/6] 编译 font_work/XnaFontRebuilder
      [3/6] 用 FontXnaBuilder.ps1 生成 5 套字体(.fnt/.txt/.png)
      [4/6] 编译 UnpackTerrariaTextAsset
      [5/6] -build 打包（官方补缺 + 本地化覆盖 + 字体替换）
            => output\data_xxx.unity3d
      [6/6] 汇总结果（并提示 Localization 的改动）

  用法（推荐直接双击同目录的「一键构建-*.bat」）：
    powershell -NoProfile -ExecutionPolicy Bypass -File .\Build-Local.ps1 -Config BIAOZHUN

  参数：
    -Config         BIAOZHUN(发布版) | ZITITIHUAN(自用版) | SIYONG(私用版)
    -SkipJsonCheck  跳过 Localization JSON 校验
    -SkipFonts      跳过字体生成（字体已生成过时可用，提速）
    -SkipBuild      只做前面的准备，不执行最终的 -build 打包
    -KeepBmfc       保留构建中被改写的 .bmfc（默认用 git 还原成仓库版本）
    -PythonExe      手动指定 python.exe 路径（校验 JSON 用）
    -NoCompress     输出「bundle 内部不压缩」的 unity3d：源包内部真实数据本来就有 720MB
                    （被 LZ4HC 压成 66.76MB 才塞进 APK），不压缩后文件约 746MB，仅本地专用。
                    不加此参数时与云端 CI 完全一致，输出 LZ4 压缩版约 79MB

  说明：本脚本兼容 Windows PowerShell 5.1（无需安装 PowerShell 7）。
================================================================
#>
[CmdletBinding()]
param(
    [ValidateSet('BIAOZHUN','ZITITIHUAN','SIYONG')]
    [string]$Config = 'BIAOZHUN',

    [switch]$SkipJsonCheck,
    [switch]$SkipFonts,
    [switch]$SkipBuild,
    [switch]$KeepBmfc,
    [switch]$UpdateChars,
    [switch]$NoCompress,
    [string]$PythonExe
)

$ErrorActionPreference = 'Stop'

# ---------- 控制台统一 UTF-8（避免 PS5.1 中文乱码） ----------
try {
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [Console]::OutputEncoding = $utf8
    $OutputEncoding = $utf8
} catch { }

# ---------- 路径 ----------
$RepoRoot  = $PSScriptRoot
$FontWork  = Join-Path $RepoRoot 'font_work'
$UtProjDir = Join-Path $RepoRoot 'UnpackTerrariaTextAsset'
$Bundle    = Join-Path $RepoRoot 'Resources\data.unity3d'
$LocDir    = Join-Path $RepoRoot 'Localization'
$OutDir    = Join-Path $RepoRoot 'output'

$ConfigMap = @{
    'BIAOZHUN'   = @{ Json = 'config-BIAOZHUN.json';   Out = 'data_biaozhun.unity3d';   Label = '发布版' }
    'ZITITIHUAN' = @{ Json = 'config-ZITITIHUAN.json'; Out = 'data_zititihuan.unity3d'; Label = '自用版' }
    'SIYONG'     = @{ Json = 'config-SIYONG.json';     Out = 'data_siyong.unity3d';     Label = '私用版' }
}
$Cfg        = $ConfigMap[$Config]
$ConfigJson = Join-Path $FontWork $Cfg.Json
$OutPath    = Join-Path $OutDir $Cfg.Out
$UtExeDir   = Join-Path $UtProjDir 'bin\Release\net8.0'

$FontNames = @('Item_Stack', 'Combat_Crit', 'Combat_Text', 'Death_Text', 'Mouse_Text')

# ---------- 输出助手 ----------
function Write-Title([string]$Text) {
    Write-Host ''
    Write-Host ('=' * 62) -ForegroundColor DarkCyan
    Write-Host ("  " + $Text) -ForegroundColor Cyan
    Write-Host ('=' * 62) -ForegroundColor DarkCyan
}
function Write-Step([string]$Text) { Write-Host '' ; Write-Host (">> " + $Text) -ForegroundColor Yellow }
function Write-Ok([string]$Text)   { Write-Host ("   [OK]   " + $Text) -ForegroundColor Green }
function Write-Info([string]$Text) { Write-Host ("   [INFO] " + $Text) -ForegroundColor Gray }
function Write-Warn2([string]$Text){ Write-Host ("   [WARN] " + $Text) -ForegroundColor DarkYellow }
function Write-Err2([string]$Text) { Write-Host ("   [FAIL] " + $Text) -ForegroundColor Red }

# ----------------------------------------------------------------
#  工具定位（不依赖 PATH，本机未配置环境变量也能跑）
# ----------------------------------------------------------------
function Resolve-DotNetExe {
    $cmd = Get-Command dotnet -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $cands = @(
        (Join-Path $env:ProgramFiles 'dotnet\dotnet.exe'),
        (Join-Path $env:LOCALAPPDATA 'Microsoft\dotnet\dotnet.exe')
    )
    if (${env:ProgramFiles(x86)}) { $cands += (Join-Path ${env:ProgramFiles(x86)} 'dotnet\dotnet.exe') }
    foreach ($p in $cands) { if ($p -and (Test-Path $p)) { return $p } }
    return $null
}

function Resolve-PythonExe {
    param([string]$Explicit)
    if ($Explicit) {
        if (Test-Path $Explicit) { return $Explicit }
        Write-Warn2 ("指定的 Python 不存在：" + $Explicit)
    }
    foreach ($name in @('python', 'python3')) {
        $cmd = Get-Command $name -ErrorAction SilentlyContinue
        if ($cmd -and $cmd.Source -and ($cmd.Source -notlike '*\WindowsApps\*')) { return $cmd.Source }
    }
    $roots = @(
        (Join-Path $env:LOCALAPPDATA 'Python'),
        (Join-Path $env:LOCALAPPDATA 'Programs\Python'),
        'C:\',
        'C:\Program Files'
    )
    foreach ($root in $roots) {
        if (-not (Test-Path $root)) { continue }
        $pattern = 'Python*'
        if ($root -eq (Join-Path $env:LOCALAPPDATA 'Python')) { $pattern = '*' }
        $dirs = Get-ChildItem -Path (Join-Path $root $pattern) -Directory -ErrorAction SilentlyContinue
        foreach ($d in $dirs) {
            $exe = Join-Path $d.FullName 'python.exe'
            if (Test-Path $exe) { return $exe }
        }
    }
    return $null
}

function Resolve-GitExe {
    $cmd = Get-Command git -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $cands = @(
        (Join-Path $env:LOCALAPPDATA 'Programs\PortableGit\cmd\git.exe'),
        (Join-Path $env:ProgramFiles 'Git\cmd\git.exe'),
        'D:\PortableGit\cmd\git.exe',
        'C:\PortableGit\cmd\git.exe',
        'D:\Git\cmd\git.exe'
    )
    if (${env:ProgramFiles(x86)}) { $cands += (Join-Path ${env:ProgramFiles(x86)} 'Git\cmd\git.exe') }
    foreach ($p in $cands) { if ($p -and (Test-Path $p)) { return $p } }
    return $null
}

# =================================================================
#  可选分支：只更新字表（chars_for_bmfc_*.txt 与对应 .bmfc 的 chars= 行）
# =================================================================
if ($UpdateChars) {
    Write-Title "更新字表（font_work\build_and_update.py）"
    $pyExe = Resolve-PythonExe -Explicit $PythonExe
    if (-not $pyExe) { Write-Err2 "未找到 Python（可用 -PythonExe 指定 python.exe 路径）"; exit 1 }
    Write-Ok ("Python：" + $pyExe)
    $pyScript = Join-Path $FontWork 'build_and_update.py'
    if (-not (Test-Path $pyScript)) { Write-Err2 ("缺少脚本：" + $pyScript); exit 1 }

    Write-Info "接下来会依次询问 biaozhun / zititihuan 的字数上限，直接回车即用默认值。"
    $env:PYTHONUTF8 = '1'
    Push-Location $FontWork
    try { & $pyExe $pyScript; $pyExit = $LASTEXITCODE }
    finally {
        Pop-Location
        Remove-Item Env:\PYTHONUTF8 -ErrorAction SilentlyContinue
    }
    if ($pyExit -ne 0) { Write-Err2 ("字表更新失败（退出码 " + $pyExit + "）"); exit 1 }
    Write-Ok "字表与 .bmfc 已更新完成，接下来可执行一键构建。"
    exit 0
}

# =================================================================
#  主流程
# =================================================================
Write-Title ("Terraria 汉化 · 本地一键构建   [" + $Cfg.Label + " / " + $Config + "]")
Write-Host ("   仓库根目录 : " + $RepoRoot) -ForegroundColor Gray
Write-Host ("   字体配置   : font_work\" + $Cfg.Json) -ForegroundColor Gray
Write-Host ("   目标输出   : output\" + $Cfg.Out) -ForegroundColor Gray
Write-Host ("   开始时间   : " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')) -ForegroundColor Gray
$sw = [System.Diagnostics.Stopwatch]::StartNew()

# ---------- [0/6] 环境自检 ----------
Write-Step "[0/6] 环境自检"

$dotnetExe = Resolve-DotNetExe
if (-not $dotnetExe) {
    Write-Err2 "未找到 dotnet，请先安装 .NET 8 SDK：https://dotnet.microsoft.com/download/dotnet/8.0"
    exit 1
}
$sdkList = @(& $dotnetExe --list-sdks 2>$null)
$has8 = $false
foreach ($line in $sdkList) { if ($line -match '^8\.') { $has8 = $true } }
if ($has8) { Write-Ok ("dotnet 就绪：" + $dotnetExe) }
else { Write-Warn2 ("未检测到 .NET 8 SDK，当前 SDK：" + ($sdkList -join ' | ')) }

if (-not (Test-Path $Bundle)) { Write-Err2 ("缺少原版资源包：" + $Bundle); exit 1 }
Write-Ok ("原版资源包 data.unity3d：" + [math]::Round((Get-Item $Bundle).Length / 1MB, 2) + " MB")

if (-not (Test-Path $LocDir))     { Write-Err2 ("缺少本地化目录：" + $LocDir); exit 1 }
if (-not (Test-Path $ConfigJson)) { Write-Err2 ("缺少字体配置：" + $ConfigJson); exit 1 }
Write-Ok "本地化目录与字体配置齐全"

$bmfontExe = Join-Path $FontWork 'bmfont64.com'
if (Test-Path $bmfontExe) { Write-Ok "BMFont 工具就绪" }
else { Write-Warn2 ("未找到 bmfont64.com，字体生成会失败：" + $bmfontExe) }

$gitExe = Resolve-GitExe
if ($gitExe) { Write-Info ("git：" + $gitExe) } else { Write-Info "未找到 git（将跳过 .bmfc 还原等 git 操作）" }

# ---------- [1/6] 校验 Localization/*.json ----------
if ($SkipJsonCheck) {
    Write-Step "[1/6] 校验 Localization JSON —— 已跳过"
} else {
    Write-Step "[1/6] 校验 Localization/*.json 格式"
    $jsonFiles = @(Get-ChildItem -Path $LocDir -Filter '*.json' -File -ErrorAction SilentlyContinue)
    if ($jsonFiles.Count -eq 0) {
        Write-Warn2 "Localization 目录下没有 .json 文件"
    } else {
        $pythonExe = Resolve-PythonExe -Explicit $PythonExe
        if ($pythonExe) { Write-Info ("校验器：Python -> " + $pythonExe) }
        else { Write-Info "未找到 Python，回退到 PowerShell 解析校验（宽松模式）" }

        $bad = @()
        foreach ($f in $jsonFiles) {
            $ok = $true
            $msg = ''
            if ($pythonExe) {
                $out = & $pythonExe -m json.tool $f.FullName 2>&1
                if ($LASTEXITCODE -ne 0) { $ok = $false; $msg = (@($out) | Select-Object -First 2) -join ' ' }
            } else {
                try { $null = ConvertFrom-Json (Get-Content -Path $f.FullName -Raw -Encoding UTF8) }
                catch { $ok = $false; $msg = $_.Exception.Message }
            }
            if ($ok) { Write-Host ("        [ok] " + $f.Name) -ForegroundColor DarkGreen }
            else {
                Write-Host ("        [x ] " + $f.Name) -ForegroundColor Red
                Write-Host ("             " + $msg) -ForegroundColor DarkRed
                $bad += $f.Name
            }
        }
        if ($bad.Count -gt 0) {
            Write-Err2 ("有 " + $bad.Count + " 个 JSON 格式错误，构建终止（与云端 CI 行为一致）")
            exit 1
        }
        Write-Ok ("JSON 校验全部通过，共 " + $jsonFiles.Count + " 个文件")
        $modDir = Join-Path $LocDir '害人汉化'
        if (Test-Path $modDir) { Write-Info "检出于 Localization\害人汉化\（构建时会用于覆盖德语资源）" }
    }
}

# ---------- [2/6] 编译 XnaFontRebuilder ----------

# 确保子脚本内部的裸 `dotnet` 命令可用（部分脚本未用绝对路径）
$dotnetDir = Split-Path $dotnetExe -Parent
if ($dotnetDir -and ($env:Path -notlike ('*' + $dotnetDir + '*'))) {
    $env:Path = $dotnetDir + ';' + $env:Path
    Write-Info ("已将 dotnet 目录加入本次会话 PATH：" + $dotnetDir)
}

Write-Step "[2/6] 编译 XnaFontRebuilder（Release）"
$xnaProj = Join-Path $FontWork 'XnaFontRebuilder\XnaFontRebuilder.csproj'
if (-not (Test-Path $xnaProj)) { Write-Err2 ("缺少工程文件：" + $xnaProj); exit 1 }
& $dotnetExe build $xnaProj -c Release --nologo -v minimal
if ($LASTEXITCODE -ne 0) { Write-Err2 "XnaFontRebuilder 编译失败"; exit 1 }
Write-Ok "XnaFontRebuilder 编译完成"

# ---------- [3/6] 生成字体 ----------
if ($SkipFonts) {
    Write-Step "[3/6] 生成字体 —— 已跳过（使用已有字体）"
    foreach ($n in $FontNames) {
        $txt = Join-Path $FontWork ($n + '\' + $n + '.txt')
        if (Test-Path $txt) { Write-Info ("已存在：" + $n) }
        else { Write-Warn2 ("缺少字体输出：" + $n) }
    }
} else {
    Write-Step ("[3/6] 生成字体（FontXnaBuilder.ps1 -ConfigFile " + $Cfg.Json + "）")
    $fontScript = Join-Path $FontWork 'FontXnaBuilder.ps1'
    if (-not (Test-Path $fontScript)) { Write-Err2 ("缺少字体脚本：" + $fontScript); exit 1 }
    Write-Info "该步骤耗时较长（生成 5 套字体纹理），请耐心等待..."
    Push-Location $FontWork
    try { & $fontScript -ConfigFile $Cfg.Json }
    finally { Pop-Location }

    $missing = @()
    foreach ($n in $FontNames) {
        if (-not (Test-Path (Join-Path $FontWork ($n + '\' + $n + '.txt')))) { $missing += $n }
    }
    if ($missing.Count -gt 0) { Write-Err2 ("字体生成不完整，缺少：" + ($missing -join ', ')); exit 1 }
    Write-Ok "5 套字体全部生成完毕"
}

# ---------- [4/6] 编译 UnpackTerrariaTextAsset ----------
Write-Step "[4/6] 编译 UnpackTerrariaTextAsset（Release）"
$utProj = Join-Path $UtProjDir 'UnpackTerrariaTextAsset.csproj'
if (-not (Test-Path $utProj)) { Write-Err2 ("缺少工程文件：" + $utProj); exit 1 }
& $dotnetExe build $utProj -c Release --nologo -v minimal
if ($LASTEXITCODE -ne 0) { Write-Err2 "UnpackTerrariaTextAsset 编译失败"; exit 1 }
Write-Ok "UnpackTerrariaTextAsset 编译完成"

# ---------- [5/6] 打包（官方补缺 + 本地化覆盖 + 字体替换） ----------
if ($SkipBuild) {
    Write-Step "[5/6] 打包 —— 已跳过（-SkipBuild）"
} else {
    Write-Step "[5/6] 打包含化包（抽取官方中文 -> 备份 zip -> -build）"
    $utDll = Join-Path $UtExeDir 'UnpackTerrariaTextAsset.dll'
    if (-not (Test-Path $utDll)) { Write-Err2 ("未找到工具：" + $utDll); exit 1 }
    if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir -Force | Out-Null }

    # --- 5a. 抽取原版自带的官方中文（必须在 -build 覆盖之前，对未修改的原版包操作）---
    $zhOutDir = Join-Path $OutDir 'original-zh-Hans'
    Push-Location $UtExeDir
    try {
        Write-Info "抽取原版自带的官方中文 -> output\original-zh-Hans"
        & $dotnetExe $utDll -extractzh $Bundle $zhOutDir
        $zhExit = $LASTEXITCODE
    } finally { Pop-Location }
    if ($zhExit -ne 0) {
        Write-Warn2 ("-extractzh 退出码 " + $zhExit + "（该包若无 zh-Hans 可忽略，继续打包）")
    } else {
        $zhCount = @(Get-ChildItem $zhOutDir -Recurse -File -ErrorAction SilentlyContinue).Count
        Write-Ok ("官方 zh-Hans 已抽取：" + $zhCount + " 个文件")
    }

    # --- 5a-2. 抽取原版英文资源 en-US（供 build_official_locale.py 当 key 存在性基准）---
    #    游戏按 key 查表，en-US 里有的 key 手机版才会真的去读；
    #    官方中文偶尔漏译，所以不能用 zh-Hans 当「这个 key 存不存在」的判据。
    $enOutDir = Join-Path $OutDir 'original-en-US'
    Push-Location $UtExeDir
    try {
        Write-Info "抽取原版英文基准 -> output\original-en-US"
        & $dotnetExe $utDll -extractzh $Bundle $enOutDir 'en-US'
        $enExit = $LASTEXITCODE
    } finally { Pop-Location }
    if ($enExit -ne 0) {
        Write-Warn2 ("-extractzh en-US 退出码 " + $enExit + "（可忽略，但 build_official_locale.py 需要它当基准）")
    } else {
        $enCount = @(Get-ChildItem $enOutDir -Recurse -File -ErrorAction SilentlyContinue).Count
        Write-Ok ("官方 en-US 基准已抽取：" + $enCount + " 个文件")
    }

    # --- 5b. 打包官方中文备份 zip（与 CI 一致：先拷到 zip-content 再压，避免多一层目录）---
    if (Test-Path $zhOutDir) {
        $zipPath = Join-Path $OutDir 'original-zh-Hans.zip'
        $tempDir = Join-Path $OutDir 'zip-content'
        Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
        New-Item -ItemType Directory -Force -Path $tempDir | Out-Null
        Copy-Item (Join-Path $zhOutDir '*') $tempDir -Recurse
        Compress-Archive -Path (Join-Path $tempDir '*') -DestinationPath $zipPath -Force
        Write-Ok ("官方 zh-Hans 备份已打包：" + $zipPath)
    } else {
        Write-Warn2 "未找到 original-zh-Hans 目录，跳过打包"
    }

    # --- 5c. 正式打包：官方补缺 + 本地化覆盖 + 字体替换 ---
    Write-Info ("原版包 : " + $Bundle)
    Write-Info ("本地化 : " + $LocDir)
    Write-Info ("字体   : " + $FontWork)
    Write-Info ("输出   : " + $OutPath)

    Push-Location $UtExeDir
    try {
        if ($NoCompress) {
            Write-Info "按 -NoCompress：输出 bundle 内部不压缩的 unity3d（真实数据约 746MB，仅本地用）"
            & $dotnetExe $utDll -build $Bundle $LocDir $FontWork $OutPath nocompress
        } else {
            & $dotnetExe $utDll -build $Bundle $LocDir $FontWork $OutPath
        }
        $buildExit = $LASTEXITCODE
    } finally { Pop-Location }

    if ($buildExit -ne 0) { Write-Err2 ("-build 执行失败（退出码 " + $buildExit + "）"); exit 1 }
    if (-not (Test-Path $OutPath)) { Write-Err2 ("未生成输出文件：" + $OutPath); exit 1 }
    Write-Ok ("打包完成：" + $OutPath)
    Write-Ok ("文件大小：" + [math]::Round((Get-Item $OutPath).Length / 1MB, 2) + " MB")
}

# ---------- [6/6] 汇总 ----------
Write-Step "[6/6] 汇总结果"
$sw.Stop()
Write-Host ("   总耗时   : " + [math]::Round($sw.Elapsed.TotalMinutes, 2) + " 分钟") -ForegroundColor Gray

# 官方新增条目补缺会就地改写 Localization/，这里提示变动情况
if ($gitExe) {
    Push-Location $RepoRoot
    try { $locChanged = @(& $gitExe status --porcelain -- 'Localization' 2>$null) } finally { Pop-Location }
    if ($locChanged.Count -gt 0) {
        Write-Warn2 ("Localization/ 有 " + $locChanged.Count + " 处改动（-build 已补入官方新增条目，可审校后提交）")
        foreach ($l in ($locChanged | Select-Object -First 10)) { Write-Host ("        " + $l) -ForegroundColor DarkYellow }
    } else {
        Write-Info "Localization/ 无改动（说明官方 zh-Hans 没有新增缺失条目）"
    }
}

# 与云端 CI 一致：字体参数更新不随构建提交，还原 .bmfc
if ($KeepBmfc) {
    Write-Info "按 -KeepBmfc 要求：保留 .bmfc 的改动"
} elseif ($gitExe) {
    Push-Location $RepoRoot
    try {
        $bmfcDirty = @(& $gitExe status --porcelain -- 'font_work' 2>$null | Where-Object { $_ -match '\.bmfc\s*$' })
        if ($bmfcDirty.Count -gt 0) {
            & $gitExe checkout -- 'font_work/*.bmfc' 2>$null
            Write-Info ("已还原 " + $bmfcDirty.Count + " 个被改写的 .bmfc（需要保留请加 -KeepBmfc）")
        }
    } finally { Pop-Location }
}

Write-Title "构建完成"
Write-Host ("   产物       : " + $OutPath) -ForegroundColor Green
Write-Host "   用法       : 把该 unity3d 放进手机游戏目录替换原文件即可生效。" -ForegroundColor Green
Write-Host "   同步仓库   : 如要把本次结果备份到 GitHub，先审校变动再 commit/push（仅作更新）。" -ForegroundColor Gray
exit 0
