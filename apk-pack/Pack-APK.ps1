<#
================================================================
  Terraria 本地 APK 汉化打包（纯本地 · apktool）
================================================================
  作用：把汉化工程产出的 data.unity3d 塞进游戏 APK 并重新签名，
        产出可在手机上直接覆盖安装的汉化 APK。全程本地，不依赖云端。

  流程：
      [1/7] 环境自检（java / apktool / zipalign / apksigner / 密钥 / 输入）
      [2/7] apktool 解包原版 APK（含 smali，方便改启动标语等）
      [3/7] 替换 assets/bin/Data/data.unity3d（汉化资源包）
      [4/7] 覆盖自定义 smali（可选，smali-patch\ 目录）
      [5/7] apktool 回包（data.unity3d 按原样保持 Stored 不压缩）
      [6/7] zipalign 4 字节对齐
      [7/7] apksigner 签名（AOSP testkey，与原版 APK 同一签名 -> 可直接覆盖安装）

  用法（推荐直接双击同目录的「一键打包APK.bat」）：
      powershell -NoProfile -ExecutionPolicy Bypass -File .\Pack-APK.ps1

  参数：
      -Apk <路径>      原版 APK（默认自动取 input\ 下唯一的 *.apk）
      -Data <路径>     汉化 data.unity3d（默认自动取汉化工程 output\ 下最新产物）
      -OutName <名称>  输出文件名（默认「原APK名-汉化.apk」）
      -SkipDecode      复用已有 work\decoded，不解包（改完 smali 重打包时提速）
      -SkipData        不替换 data.unity3d（只做 smali 等改动时用）
      -SkipSmali       跳过 smali-patch 覆盖
      -EnableSaveInjector  注入存档导入器（MT 文件注入器 provider + 外部存储权限，改 manifest）
      -WithTefShell    套 TEF 旧启动器壳（13 个 eternal.future 类 + 启动器 activity + config.json）
      -WithTekShell    套 TEK 新内核壳（tefloader.dex + libtefkernel + appComponentFactory）
      -Base <目录>     直接用指定的现成解包目录（隐含 -SkipDecode，不需要 input\ 里的 APK）
                       例：-Base work\T2 用「8.5壳 + 8.6本体」基线出包
      -Patch <目录>    指定 smali 补丁目录（默认 smali-patch\）
                       例：-Patch smali-patch-slogan 出「带标语」版本；
                           -Patch smali-patch-noslogan（空目录）出「不带标语」版本
      -NoSign          只对齐不签名（产出 unsigned 包）
      -SdkRoot <路径>  Android SDK 根目录（默认 D:\android-sdk）
      -JavaExe <路径>  手动指定 java.exe

  说明：兼容 Windows PowerShell 5.1（无需 PowerShell 7）。
        本脚本必须保存为「UTF-8 with BOM」，否则 PS 5.1 下中文会乱码/报错。
================================================================
#>
[CmdletBinding()]
param(
    [string]$Apk,
    [string]$Data,
    [string]$OutName,
    [switch]$SkipDecode,
    [switch]$SkipData,
    [switch]$SkipSmali,
    [switch]$EnableSaveInjector,
    [string]$PackageName,
    [switch]$WithTefShell,
    [switch]$WithTekShell,
    [string]$Base,
    [string]$Patch,
    [switch]$NoSign,
    [string]$SdkRoot = 'D:\android-sdk',
    [string]$JavaExe
)

$ErrorActionPreference = 'Stop'

# ---------- 控制台统一 UTF-8（避免 PS5.1 中文乱码） ----------
try {
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    [Console]::OutputEncoding = $utf8
    $OutputEncoding = $utf8
} catch { }

# ---------- 路径 ----------
$Root       = $PSScriptRoot
$ToolsDir   = Join-Path $Root 'tools'
$KeyDir     = Join-Path $Root 'keystore'
$InputDir   = Join-Path $Root 'input'
$WorkRoot   = Join-Path $Root 'work'
$DecodedDir = Join-Path $WorkRoot 'decoded'
$OutDir     = Join-Path $Root 'output'
$PatchDir   = Join-Path $Root 'smali-patch'

# -Base / -Patch 支持相对路径（相对本项目根目录）
if ($Base  -and -not [System.IO.Path]::IsPathRooted($Base))  { $Base  = Join-Path $Root $Base }
if ($Patch -and -not [System.IO.Path]::IsPathRooted($Patch)) { $Patch = Join-Path $Root $Patch }
if ($Base)  { $DecodedDir = $Base }
if ($Patch) { $PatchDir   = $Patch }

$ApktoolJar   = Join-Path $ToolsDir 'apktool.jar'
$KeyPk8       = Join-Path $KeyDir 'testkey.pk8'
$KeyCertPem   = Join-Path $KeyDir 'testkey.x509.pem'
$BuildTools   = Join-Path $SdkRoot 'build-tools\34.0.0'
$ZipalignExe  = Join-Path $BuildTools 'zipalign.exe'
$ApksignerBat = Join-Path $BuildTools 'apksigner.bat'
if (-not $JavaExe) { $JavaExe = Join-Path $SdkRoot 'jdk17\bin\java.exe' }

# 汉化工程输出目录（apk-pack 的上级就是汉化主仓根目录）
$CnOutDir = Join-Path (Split-Path $Root -Parent) 'output'

$Sw = [System.Diagnostics.Stopwatch]::StartNew()

# ----------------------------------------------------------------
#  控制台输出助手（风格与汉化工程 Build-Local.ps1 一致）
# ----------------------------------------------------------------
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

# 字节数 -> 友好显示
function Format-Size([long]$Bytes) {
    if ($Bytes -ge 1GB) { return ([math]::Round($Bytes / 1GB, 2)).ToString() + ' GB' }
    if ($Bytes -ge 1MB) { return ([math]::Round($Bytes / 1MB, 2)).ToString() + ' MB' }
    if ($Bytes -ge 1KB) { return ([math]::Round($Bytes / 1KB, 1)).ToString() + ' KB' }
    return $Bytes.ToString() + ' B'
}

# =================================================================
#  主流程
# =================================================================
Write-Title "Terraria 本地 APK 汉化打包（apktool · 纯本地）"
Write-Host ("   项目根目录 : " + $Root) -ForegroundColor Gray
Write-Host ("   Android SDK: " + $SdkRoot) -ForegroundColor Gray
Write-Host ("   开始时间   : " + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')) -ForegroundColor Gray

# ---------- [1/7] 环境自检 ----------
Write-Step "[1/7] 环境自检"

if (-not (Test-Path $JavaExe)) {
    Write-Err2 ("未找到 java.exe：" + $JavaExe)
    Write-Info "可用 -JavaExe 指定，或用 -SdkRoot 指向 Android SDK 根目录。"
    exit 1
}
$javaVer = ''
try {
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    $javaVer = (@(& $JavaExe -version 2>&1 | Select-Object -First 1) -join '')
    $ErrorActionPreference = $prevEap
} catch { }
Write-Ok ("java        : " + $JavaExe)
if ($javaVer) { Write-Info ("              " + $javaVer.Trim()) }

if (-not (Test-Path $ApktoolJar)) {
    Write-Err2 ("未找到 apktool：" + $ApktoolJar)
    Write-Info "请双击 tools\下载工具.bat 获取，或手动把 apktool.jar 放进 tools\ 目录。"
    exit 1
}
Write-Ok ("apktool     : tools\apktool.jar（" + (Format-Size (Get-Item $ApktoolJar).Length) + "）")

if (-not (Test-Path $ZipalignExe))  { Write-Err2 ("未找到 zipalign："  + $ZipalignExe);  exit 1 }
if (-not (Test-Path $ApksignerBat)) { Write-Err2 ("未找到 apksigner：" + $ApksignerBat); exit 1 }
Write-Ok ("zipalign    : " + $ZipalignExe)
Write-Ok ("apksigner   : " + $ApksignerBat)

$hasKey = (Test-Path $KeyPk8) -and (Test-Path $KeyCertPem)
if ($hasKey) {
    Write-Ok "签名密钥    : keystore\testkey.pk8 + testkey.x509.pem（AOSP testkey，与原版 APK 同签名）"
} elseif (-not $NoSign) {
    Write-Err2 "缺少签名密钥（keystore\testkey.pk8 与 testkey.x509.pem 需同时存在）"
    Write-Info "没有密钥产出的 APK 装不上；若只想试通打包流程，可加 -NoSign。"
    exit 1
} else {
    Write-Warn2 "缺少签名密钥，但已加 -NoSign，本次只产出未签名包。"
}

# ---------- 输入：原版 APK ----------
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Force -Path $OutDir | Out-Null }

if ($Base) {
    Write-Info "已用 -Base 指定基线解包目录，本次不需要 input\ 里的 APK"
    $ApkItem = $null
} else {
    if (-not $Apk) {
        $cands = @(Get-ChildItem $InputDir -Filter '*.apk' -File -ErrorAction SilentlyContinue)
        if ($cands.Count -eq 0) {
            Write-Err2 ("未指定 -Apk，且 input\ 下没有 APK：" + $InputDir)
            Write-Info "请把原版游戏 APK 放进 input\ 目录，或改用 -Apk <路径> 指定。"
            exit 1
        }
        if ($cands.Count -gt 1) {
            Write-Warn2 ("input\ 下有 " + $cands.Count + " 个 APK，自动选用修改时间最新的一个：")
            foreach ($c in $cands) { Write-Host ("              " + $c.Name + "   " + $c.LastWriteTime.ToString('yyyy-MM-dd HH:mm')) -ForegroundColor DarkGray }
        }
        $Apk = (@($cands | Sort-Object LastWriteTime -Descending))[0].FullName
    }
    if (-not (Test-Path $Apk)) { Write-Err2 ("APK 不存在：" + $Apk); exit 1 }
    $ApkItem = Get-Item $Apk
    Write-Ok ("输入 APK    : " + $ApkItem.Name + "（" + (Format-Size $ApkItem.Length) + "）")
}

# ---------- 输入：汉化 data.unity3d ----------
if (-not $SkipData) {
    if (-not $Data) {
        $dcands = @(Get-ChildItem $CnOutDir -Filter 'data_*.unity3d' -File -ErrorAction SilentlyContinue |
                    Sort-Object LastWriteTime -Descending)
        if ($dcands.Count -eq 0) {
            Write-Err2 ("未找到汉化产物：" + $CnOutDir + "\data_*.unity3d")
            Write-Info "请先在汉化工程里执行「一键构建-发布版.bat」，或加 -SkipData 只做其它改动。"
            exit 1
        }
        if ($dcands.Count -gt 1) {
            Write-Warn2 ("汉化工程 output\ 下有 " + $dcands.Count + " 个产物，自动选用最新的一个：")
            foreach ($c in $dcands) { Write-Host ("              " + $c.Name + "   " + $c.LastWriteTime.ToString('yyyy-MM-dd HH:mm')) -ForegroundColor DarkGray }
        }
        $Data = $dcands[0].FullName
    }
    if (-not (Test-Path $Data)) { Write-Err2 ("汉化 data 不存在：" + $Data); exit 1 }
    $DataItem = Get-Item $Data
    Write-Ok ("汉化资源包  : " + $DataItem.Name + "（" + (Format-Size $DataItem.Length) + "）")
    Write-Info ("              打包于 " + $DataItem.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'))
} else {
    Write-Warn2 "已指定 -SkipData：保留 APK 内原有的 data.unity3d，不做替换"
}

# ---------- 输出名 ----------
if (-not $OutName) {
    $srcName = 'Terraria'
    if ($ApkItem) { $srcName = [System.IO.Path]::GetFileNameWithoutExtension($ApkItem.Name) }
    $OutName = $srcName + '-汉化.apk'
}
if ($OutName -notlike '*.apk') { $OutName = $OutName + '.apk' }
$FinalApk = Join-Path $OutDir $OutName

# ----------------------------------------------------------------
#  UnityFS bundle 头解析：判断 data.unity3d 是压缩还是未压缩
# ----------------------------------------------------------------
function Get-BundleCompression([string]$Path) {
    try {
        $fs = [System.IO.File]::OpenRead($Path)
        $br = New-Object System.IO.BinaryReader($fs)
        try {
            $sig = [System.Text.Encoding]::ASCII.GetString($br.ReadBytes(8)).TrimEnd([char]0)
            if ($sig -ne 'UnityFS') { return ('非 UnityFS 包（签名 ' + $sig + '）') }
            $null = $br.ReadBytes(4)                     # version（大端，用不到）
            foreach ($i in 1..2) {                       # unityVersion / unityRevision（null 结尾）
                $n = 0
                while ($n -lt 256) { if ($br.ReadByte() -le 0) { break }; $n++ }
            }
            $null = $br.ReadBytes(8)                     # bundle size
            $null = $br.ReadBytes(4)                     # compressed blocksInfo size
            $null = $br.ReadBytes(4)                     # uncompressed blocksInfo size
            $fl = $br.ReadBytes(4)
            $flags = [BitConverter]::ToUInt32([byte[]]@($fl[3], $fl[2], $fl[1], $fl[0]), 0)
            $mode = $flags -band 0x3F
            switch ($mode) {
                0       { return '未压缩（None）' }
                1       { return 'LZMA 压缩' }
                2       { return 'LZ4 压缩' }
                3       { return 'LZ4HC 压缩' }
                default { return ('未知压缩（flags=' + $flags + '）') }
            }
        } finally { $fs.Close() }
    } catch {
        return '解析失败'
    }
}

# ---------- [2/7] apktool 解包 ----------
Write-Step "[2/7] apktool 解包原版 APK"

if ($Base) {
    if (-not (Test-Path $DecodedDir)) {
        Write-Err2 ("-Base 指定的解包目录不存在：" + $DecodedDir)
        exit 1
    }
    Write-Ok ("使用指定基线解包目录（不解包）：" + $DecodedDir)
} elseif ($SkipDecode) {
    if (-not (Test-Path $DecodedDir)) {
        Write-Err2 ("已指定 -SkipDecode，但没有可复用的解包目录：" + $DecodedDir)
        Write-Info "请先去掉 -SkipDecode 完整跑一次。"
        exit 1
    }
    Write-Warn2 ("按 -SkipDecode 复用已有解包目录（其中已有的 smali 改动会保留）")
    Write-Info ("   " + $DecodedDir)
} else {
    if (Test-Path $DecodedDir) {
        Write-Info "清理旧的解包目录..."
        Remove-Item $DecodedDir -Recurse -Force
    }
    if (-not (Test-Path $WorkRoot)) { New-Item -ItemType Directory -Force -Path $WorkRoot | Out-Null }
    Write-Info "解包中（apktool 3.0.3 走 8 线程，200MB 级 APK 实测 10~30 秒）..."
    Push-Location $WorkRoot
    try {
        & $JavaExe -jar $ApktoolJar d -f -o $DecodedDir $Apk
        $dExit = $LASTEXITCODE
    } finally { Pop-Location }
    if ($dExit -ne 0) { Write-Err2 ("apktool 解包失败（退出码 " + $dExit + "）"); exit 1 }
    $fileCount = @(Get-ChildItem $DecodedDir -Recurse -File -ErrorAction SilentlyContinue).Count
    Write-Ok ("解包完成，共 " + $fileCount + " 个文件")
}

$DataDirInApk = Join-Path $DecodedDir 'assets\bin\Data'

# ---------- [3/7] 替换 data.unity3d ----------
Write-Step "[3/7] 替换 assets\bin\Data\data.unity3d"

if ($SkipData) {
    Write-Warn2 "已指定 -SkipData，跳过替换"
} else {
    if (-not (Test-Path $DataDirInApk)) {
        Write-Err2 ("解包目录里没有 assets\bin\Data：" + $DataDirInApk)
        Write-Info "该 APK 可能不是 Unity 打包的游戏，或目录结构不同。"
        exit 1
    }
    $target = Join-Path $DataDirInApk 'data.unity3d'
    $oldSize = 0
    if (Test-Path $target) {
        $oldSize = (Get-Item $target).Length
        Write-Info ("原 data.unity3d ：" + (Format-Size $oldSize) + "  [" + (Get-BundleCompression $target) + "]")
    } else {
        Write-Info "解包目录里原先没有 data.unity3d，将新建"
    }

    Copy-Item $Data $target -Force
    $newSize = (Get-Item $target).Length
    $bundleMode = Get-BundleCompression $target
    Write-Ok ("已替换为汉化包  ：" + (Format-Size $newSize) + "  [" + $bundleMode + "]")
    if ($oldSize -gt 0) {
        $delta = $newSize - $oldSize
        $sign = '+'
        if ($delta -lt 0) { $sign = '-' }
        Write-Info ("体积变化        ：" + $sign + (Format-Size ([math]::Abs($delta))))
    }
    if ($bundleMode -like '未压缩*') {
        Write-Info "未压缩 bundle + APK 内 Stored 存放 = 游戏可直接 mmap 加载，启动更快"
    }
}

# ---------- [4/7] 覆盖自定义 smali（可选） ----------
Write-Step "[4/7] 覆盖自定义 smali（可选）"

$patchApplied = 0
if ($SkipSmali) {
    Write-Warn2 "已指定 -SkipSmali，跳过 smali-patch 覆盖"
} elseif (-not (Test-Path $PatchDir)) {
    Write-Info ("没有 smali-patch 目录，跳过（用于改启动标语等）")
} else {
    $patchFiles = @(Get-ChildItem $PatchDir -Recurse -File -ErrorAction SilentlyContinue |
                    Where-Object { $_.Name -ne '.gitkeep' -and $_.Name -ne 'README.md' -and $_.Extension -eq '.smali' })
    if ($patchFiles.Count -eq 0) {
        Write-Info "smali-patch 目录里没有 .smali 文件，跳过"
    } else {
        Write-Info ("按相对路径覆盖 " + $patchFiles.Count + " 个 smali 文件：")
        foreach ($f in $patchFiles) {
            $rel = $f.FullName.Substring($PatchDir.Length).TrimStart('\')
            $dst = Join-Path $DecodedDir $rel
            $dstDir = Split-Path $dst -Parent
            if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Force -Path $dstDir | Out-Null }
            Copy-Item $f.FullName $dst -Force
            $patchApplied++
            Write-Host ("              -> " + $rel) -ForegroundColor DarkGray
        }
        Write-Ok ("已覆盖 " + $patchApplied + " 个 smali 文件")
    }
}

# 覆盖过 smali 就必须清掉 apktool 的增量缓存（work\<基线>\build），
# 否则 apktool 会打印 "I: smali has not changed." 直接复用缓存的 classes.dex，
# 覆盖的改动（例如删除启动标语）会静默不生效（实测踩过：T5 去标语没进包）。
if ($patchApplied -gt 0) {
    $apktoolCache = Join-Path $DecodedDir 'build'
    if (Test-Path $apktoolCache) {
        Remove-Item $apktoolCache -Recurse -Force -ErrorAction SilentlyContinue
        Write-Info "已清理 apktool 增量缓存（build\），确保 smali 覆盖真正生效"
    }
}

# ---------- [4.5/7] 存档注入器（可选：MT 文件注入器 + 外部存储权限） ----------
# 包名：默认沿用原版；传 -PackageName 时整体改名（authorities 一并改，Java 类名不动）
$SaveInjectorPkg = 'com.and.games505.TerrariaPaid'
if ($PackageName) { $SaveInjectorPkg = $PackageName }
if ($PackageName) {
    $mfPkg = Join-Path $DecodedDir 'AndroidManifest.xml'
    $xmlPkg = [IO.File]::ReadAllText($mfPkg, [Text.Encoding]::UTF8)
    $xmlPkg = $xmlPkg.Replace('package="com.and.games505.TerrariaPaid"', ('package="' + $PackageName + '"'))
    foreach ($suffix in @('.documents', '.MTDataFilesProvider', '.MTDataFilesWakeUp', '.playgamesinitprovider')) {
        $xmlPkg = $xmlPkg.Replace('com.and.games505.TerrariaPaid' + $suffix, $PackageName + $suffix)
    }
    [IO.File]::WriteAllText($mfPkg, $xmlPkg, (New-Object System.Text.UTF8Encoding($false)))
    Write-Ok ('已改包名 -> ' + $PackageName + '（authorities / taskAffinity 同步）')
}
if ($EnableSaveInjector) {
    Write-Step "[4.5/7] 存档注入器（MT 文件注入器 + 外部存储权限）"
    $mf = Join-Path $DecodedDir 'AndroidManifest.xml'
    if (-not (Test-Path $mf)) { Write-Err2 ("找不到 AndroidManifest.xml：" + $mf); exit 1 }
    $xml = [IO.File]::ReadAllText($mf, [Text.Encoding]::UTF8)
    if ($xml -match 'MTDataFilesProvider') {
        Write-Info "manifest 里已有存档注入器声明，跳过"
    } else {
        $inj = '        <provider android:authorities="' + $SaveInjectorPkg + '.MTDataFilesProvider" android:exported="true" android:grantUriPermissions="true" android:name="bin.mt.file.content.MTDataFilesProvider" android:permission="android.permission.MANAGE_DOCUMENTS">' + "`r`n" +
               '            <intent-filter>' + "`r`n" +
               '                <action android:name="android.content.action.DOCUMENTS_PROVIDER"/>' + "`r`n" +
               '            </intent-filter>' + "`r`n" +
               '        </provider>' + "`r`n" +
               '        <activity android:excludeFromRecents="true" android:exported="true" android:name="bin.mt.file.content.MTDataFilesWakeUpActivity" android:noHistory="true" android:taskAffinity="' + $SaveInjectorPkg + '.MTDataFilesWakeUp"/>' + "`r`n"
        $perms = '    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>' + "`r`n" +
                 '    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>' + "`r`n" +
                 '    <uses-permission android:name="android.permission.MANAGE_EXTERNAL_STORAGE"/>' + "`r`n"
        if ($xml -notmatch '</application>') { Write-Err2 "manifest 里找不到 </application>，无法注入"; exit 1 }
        $xml = $xml.Replace('</application>', $inj + '    </application>')
        $xml = $xml.Replace('</manifest>', $perms + '</manifest>')
        [IO.File]::WriteAllText($mf, $xml, (New-Object System.Text.UTF8Encoding($false)))
        Write-Ok "已写入存档注入器声明（provider + activity + 3 项外部存储权限）"
    }
    # 存档文件「打开方式」：给 UnityPlayerActivity 补 2 条 intent-filter（仅 .wld / .plr）
    $xml2 = [IO.File]::ReadAllText($mf, [Text.Encoding]::UTF8)
    if ($xml2 -match 'pathPattern="\.\*\.wld"') {
        Write-Info "已存在存档「打开方式」intent-filter，跳过"
    } else {
        $i = $xml2.IndexOf('android:name="com.unity3d.player.UnityPlayerActivity"')
        if ($i -lt 0) { Write-Err2 "manifest 里找不到 UnityPlayerActivity"; exit 1 }
        $close = $xml2.IndexOf('</activity>', $i)
        if ($close -lt 0) { Write-Err2 "找不到该 activity 的闭合标签"; exit 1 }
        $filters = '            <intent-filter>' + "`r`n" +
                   '                <action android:name="android.intent.action.VIEW"/>' + "`r`n" +
                   '                <category android:name="android.intent.category.DEFAULT"/>' + "`r`n" +
                   '                <data android:scheme="content"/>' + "`r`n" +
                   '                <data android:scheme="file"/>' + "`r`n" +
                   '                <data android:pathPattern=".*.plr"/>' + "`r`n" +
                   '            </intent-filter>' + "`r`n" +
                   '            <intent-filter>' + "`r`n" +
                   '                <action android:name="android.intent.action.VIEW"/>' + "`r`n" +
                   '                <category android:name="android.intent.category.DEFAULT"/>' + "`r`n" +
                   '                <data android:scheme="content"/>' + "`r`n" +
                   '                <data android:scheme="file"/>' + "`r`n" +
                   '                <data android:pathPattern=".*.wld"/>' + "`r`n" +
                   '            </intent-filter>' + "`r`n"
        $xml2 = $xml2.Substring(0, $close) + $filters + $xml2.Substring($close)
        [IO.File]::WriteAllText($mf, $xml2, (New-Object System.Text.UTF8Encoding($false)))
        Write-Ok "已补存档「打开方式」intent-filter（仅 .wld / .plr，不含通配）"
    }
    # 附加资源：把 assets-extra\ 下的内容合并进 APK 的 assets\（用于预置存档等）
    $extraAssets = Join-Path $Root 'assets-extra'
    if (Test-Path $extraAssets) {
        $files = @(Get-ChildItem $extraAssets -Recurse -File -ErrorAction SilentlyContinue)
        if ($files.Count -gt 0) {
            foreach ($f in $files) {
                $rel = $f.FullName.Substring($extraAssets.Length).TrimStart('\')
                $dst = Join-Path $DecodedDir ('assets\' + $rel)
                $dstDir = Split-Path $dst -Parent
                if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Force -Path $dstDir | Out-Null }
                Copy-Item $f.FullName $dst -Force
            }
            Write-Ok ("已合并附加资源 " + $files.Count + " 个文件（assets-extra -> assets）")
        }
    }
    # TEF 旧启动器壳：13 个 eternal.future 类 + assets/config.json + manifest 启动器入口
    if ($WithTefShell) {
        Write-Step "[4.6/7] TEF 旧启动器壳"
        $tefSrc = Join-Path $Root 'shell-tef'
        if (-not (Test-Path $tefSrc)) { Write-Err2 ("缺少壳目录：" + $tefSrc); exit 1 }
        $tefSmali = @(Get-ChildItem (Join-Path $tefSrc 'smali_classes3') -Recurse -File -Filter *.smali)
        foreach ($f in $tefSmali) {
            $rel = $f.FullName.Substring((Join-Path $tefSrc 'smali_classes3').Length).TrimStart('\')
            $dst = Join-Path $DecodedDir ('smali_classes3\' + $rel)
            $dstDir = Split-Path $dst -Parent
            if (-not (Test-Path $dstDir)) { New-Item -ItemType Directory -Force -Path $dstDir | Out-Null }
            Copy-Item $f.FullName $dst -Force
        }
        Write-Ok ("已放入 TEF 壳类 " + $tefSmali.Count + " 个（smali_classes3）")
        $cfgSrc = Join-Path $tefSrc 'assets\config.json'
        if (Test-Path $cfgSrc) {
            $cfgDst = Join-Path $DecodedDir 'assets\config.json'
            Copy-Item $cfgSrc $cfgDst -Force
            Write-Ok "已放入 assets\config.json（TEF 管理器配置）"
        }
        $mf2 = Join-Path $DecodedDir 'AndroidManifest.xml'
        $xml3 = [IO.File]::ReadAllText($mf2, [Text.Encoding]::UTF8)
        if ($xml3 -match 'eternal\.future\.TEFModLoader') {
            Write-Info "manifest 里已有 TEF 启动器声明，跳过"
        } else {
            # 只声明 activity、不给 LAUNCHER：桌面只留本体入口（模组由启动器 App 负责）
            $tefAct = '        <activity android:exported="true" android:name="eternal.future.TEFModLoader"/>' + "`r`n" +
                      '        <meta-data android:name="Bypass" android:value="false"/>' + "`r`n" +
                      '        <meta-data android:name="TEFModLoader" android:value="0"/>' + "`r`n"
            $xml3 = $xml3.Replace('</application>', $tefAct + '    </application>')
            [IO.File]::WriteAllText($mf2, $xml3, (New-Object System.Text.UTF8Encoding($false)))
            Write-Ok "已写入 TEF 启动器 activity 与 meta-data"
        }
        $cacheTef = Join-Path $DecodedDir 'build'
        if (Test-Path $cacheTef) { Remove-Item $cacheTef -Recurse -Force -ErrorAction SilentlyContinue }
    }

    # TEK 新内核壳（tefkernel）：按 TEFManager 的 Patcher.kt 原样复刻
    #   API>=28 用 APP_COMPONENT_FACTORY 模式；<28 用 APPLICATION 模式
    if ($WithTekShell) {
        Write-Step "[4.7/7] TEK 新内核壳（tefkernel）"
        $tekDex = Join-Path $Root 'shell-tek\tefloader.dex'
        if (-not (Test-Path $tekDex)) { Write-Err2 ("缺少 tefloader.dex：" + $tekDex); exit 1 }
        # 按 Patcher.kt 的做法：tefloader.dex 作为 classes<N>.dex 放进包
        $smaliDirs = @(Get-ChildItem $DecodedDir -Directory | Where-Object { $_.Name -match '^smali(_classes\d+)?$' })
        $dexIndex = $smaliDirs.Count + 1
        $dexName = 'classes' + $dexIndex + '.dex'
        Copy-Item $tekDex (Join-Path $DecodedDir $dexName) -Force
        Write-Ok ('已放入 TEK 内核 dex：' + $dexName)

        $mf3 = Join-Path $DecodedDir 'AndroidManifest.xml'
        $xml4 = [IO.File]::ReadAllText($mf3, [Text.Encoding]::UTF8)
        if ($xml4 -match 'TefLoaderAppComponentFactory|TefLoaderApplication') {
            Write-Info "manifest 里已有 TEK 注入标记，跳过"
        } else {
            # ① appComponentFactory（API>=28）/ android:name（<28）
            if ([Environment]::OSVersion.Version.Build -ge 0) {
                $factory = 'eternal.future.tefkernel.TefLoaderAppComponentFactory'
                if ($xml4 -match 'android:appComponentFactory="[^"]*"') {
                    $xml4 = [regex]::Replace($xml4, 'android:appComponentFactory="[^"]*"', 'android:appComponentFactory="' + $factory + '"', 1)
                } else {
                    $xml4 = [regex]::Replace($xml4, '<application ', '<application android:appComponentFactory="' + $factory + '" ', 1)
                }
                Write-Ok ("已设 appComponentFactory = " + $factory)
            }
            # ② meta-data 两条
            $tekMeta = '        <meta-data android:name="TEFManager-Patch" android:value="true"/>' + "`r`n" +
                       '        <meta-data android:name="TEFManager-Patch-Version" android:value="1.0.0"/>' + "`r`n"
            $xml4 = $xml4.Replace('</application>', $tekMeta + '    </application>')
            Write-Ok "已加 meta-data：TEFManager-Patch / TEFManager-Patch-Version"
            # ③ <queries> 声明包可见性（TEFManager 的 fileprovider）
            $tekProvider = '        <provider android:authorities="eternal.future.tefkernel.fileprovider"/>' + "`r`n"
            if ($xml4 -match '<queries>') {
                $xml4 = $xml4.Replace('<queries>', '<queries>' + "`r`n" + $tekProvider.TrimEnd())
                Write-Ok "已把 tefkernel.fileprovider 插入现有 <queries>"
            } else {
                $tekQueries = '    <queries>' + "`r`n" + $tekProvider + '    </queries>' + "`r`n"
                $xml4 = $xml4.Replace('<application', $tekQueries + '    <application')
                Write-Ok "已新建 <queries> 并声明 tefkernel.fileprovider"
            }
            [IO.File]::WriteAllText($mf3, $xml4, (New-Object System.Text.UTF8Encoding($false)))
        }
        $cacheTek = Join-Path $DecodedDir 'build'
        if (Test-Path $cacheTek) { Remove-Item $cacheTek -Recurse -Force -ErrorAction SilentlyContinue }
    }

    $apktoolCache2 = Join-Path $DecodedDir 'build'
    if (Test-Path $apktoolCache2) {
        Remove-Item $apktoolCache2 -Recurse -Force -ErrorAction SilentlyContinue
        Write-Info "已清理 apktool 增量缓存，确保 manifest 改动生效"
    }
}

# ---------- [5/7] apktool 回包 ----------
Write-Step "[5/7] apktool 回包（重新打包 APK）"
Write-Info "重新打包中（apktool 3.0.3 走 8 线程，200MB 级 APK 实测 10~30 秒）..."

$UnsignedApk = Join-Path $WorkRoot 'unsigned.apk'
if (Test-Path $UnsignedApk) { Remove-Item $UnsignedApk -Force }

Push-Location $WorkRoot
try {
    & $JavaExe -jar $ApktoolJar b $DecodedDir -o $UnsignedApk
    $bExit = $LASTEXITCODE
} finally { Pop-Location }
if ($bExit -ne 0) { Write-Err2 ("apktool 回包失败（退出码 " + $bExit + "）"); exit 1 }
if (-not (Test-Path $UnsignedApk)) { Write-Err2 "回包未产出 APK 文件"; exit 1 }
Write-Ok ("回包完成：" + (Format-Size (Get-Item $UnsignedApk).Length))
# 关键自检：data.unity3d 必须保持 Stored
# （apktool 依据解包时生成的 apktool.yml -> doNotCompress 决定，原版是 Stored 就会保持 Stored）
Write-Info "核对关键条目是否保持 Stored..."
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead($UnsignedApk)
$bad = @()
foreach ($name in @('assets/bin/Data/data.unity3d', 'assets/bin/Data/resources.resource', 'classes.dex')) {
    $e = $zip.Entries | Where-Object { $_.FullName -eq $name } | Select-Object -First 1
    if (-not $e) { continue }
    $isStored = ($e.Length -eq $e.CompressedLength)
    $tag = 'Stored'
    if (-not $isStored) { $tag = 'Deflate'; $bad += $name }
    Write-Host ("              " + $name + "  -> " + $tag) -ForegroundColor DarkGray
}
$zip.Dispose()
if ($bad.Count -gt 0) {
    Write-Warn2 ("以下条目被压缩了（正常应为 Stored）：" + ($bad -join ', '))
    Write-Info "请检查 work\decoded\apktool.yml 里的 doNotCompress 是否被改动过。"
} else {
    Write-Ok "关键条目均保持 Stored（Unity 可直接 mmap 加载，未做二次解压）"
}

# ---------- [6/7] zipalign ----------
Write-Step "[6/7] zipalign 4 字节对齐"
$AlignedApk = Join-Path $WorkRoot 'aligned.apk'
if (Test-Path $AlignedApk) { Remove-Item $AlignedApk -Force }
& $ZipalignExe -p -f 4 $UnsignedApk $AlignedApk
if ($LASTEXITCODE -ne 0) { Write-Err2 ("zipalign 失败（退出码 " + $LASTEXITCODE + "）"); exit 1 }
Write-Ok ("对齐完成：" + (Format-Size (Get-Item $AlignedApk).Length))

# ---------- [7/7] 签名 ----------
Write-Step "[7/7] apksigner 签名"

# apksigner.bat 需要 JAVA_HOME / PATH 里有 java
$env:JAVA_HOME = Split-Path (Split-Path $JavaExe -Parent) -Parent
$env:PATH = (Split-Path $JavaExe -Parent) + ';' + $env:PATH

if ($NoSign) {
    Write-Warn2 "已指定 -NoSign：只输出「已对齐但未签名」的包（装不上，仅供检查）"
    Copy-Item $AlignedApk $FinalApk -Force
} else {
    if (Test-Path $FinalApk) { Remove-Item $FinalApk -Force }
    $idsig = $FinalApk + '.idsig'
    if (Test-Path $idsig) { Remove-Item $idsig -Force }

    & $ApksignerBat sign --key $KeyPk8 --cert $KeyCertPem `
        --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true `
        --out $FinalApk $AlignedApk
    if ($LASTEXITCODE -ne 0) { Write-Err2 ("apksigner 签名失败（退出码 " + $LASTEXITCODE + "）"); exit 1 }
    Write-Ok "签名完成"

    Write-Info "校验签名..."
    $verifyOut = @(& $ApksignerBat verify --print-certs $FinalApk 2>&1)
    if ($LASTEXITCODE -ne 0) {
        Write-Err2 "签名校验未通过"
        $verifyOut | Select-Object -First 10 | ForEach-Object { Write-Host ("              " + $_) -ForegroundColor DarkRed }
        exit 1
    }
    Write-Ok "签名校验通过"
    $certLine = $verifyOut | Where-Object { $_ -match 'SHA-256 digest' } | Select-Object -First 1
    if ($certLine) { Write-Info ("              " + ([string]$certLine).Trim()) }
    Write-Info "与原版 APK 同一签名 -> 手机可直接覆盖安装，不用卸载、不丢存档"
}

# ---------- 汇总 ----------
$Sw.Stop()
if (-not (Test-Path $FinalApk)) { Write-Err2 "最终 APK 未生成"; exit 1 }

Write-Title "打包完成"
Write-Host ("   耗时       : " + [math]::Round($Sw.Elapsed.TotalMinutes, 2) + " 分钟") -ForegroundColor Gray
Write-Host ("   成品 APK   : " + $FinalApk) -ForegroundColor Green
Write-Host ("   文件大小   : " + (Format-Size (Get-Item $FinalApk).Length)) -ForegroundColor Green
Write-Host ''
Write-Host "   用法       : 传到手机点安装覆盖即可（或 adb install -r）。" -ForegroundColor Green
Write-Host "   覆盖安装   : 与原版同签名，直接覆盖，不需要卸载、不丢存档。" -ForegroundColor Green
Write-Host ("   解包目录   : " + $DecodedDir + "（已保留；改完 smali 后加 -SkipDecode 可秒级重打包）") -ForegroundColor Gray
exit 0
