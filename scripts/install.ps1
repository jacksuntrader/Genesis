# 创世 (Genesis) v1.0.8 LTS Windows 11 原生单行一键安装脚本 (PowerShell)
$ErrorActionPreference = "Stop"

$RepoUrl = if ($env:GENESIS_REPO_URL) { $env:GENESIS_REPO_URL } else { "https://github.com/jacksuntrader/Genesis.git" }
$InstallHome = if ($env:GENESIS_HOME) { $env:GENESIS_HOME } else { Join-Path $HOME ".genesis" }
$BinDir = Join-Path $InstallHome "bin"

Write-Host "=== 正在安装 创世 (Genesis) v1.0.8 LTS Windows 11 原生中文系统编程语言 ===" -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $InstallHome | Out-Null
New-Item -ItemType Directory -Force -Path $BinDir | Out-Null

if ((Test-Path ".\bin\创世.exe") -and (Test-Path ".\编译器") -and (Test-Path ".\标准库")) {
    $SrcDir = (Get-Location).Path
    Write-Host "[1/3] 检测到本地创世仓库：$SrcDir"
} else {
    $SrcDir = Join-Path $InstallHome "repo"
    Write-Host "[1/3] 正在同步官方仓库 ($RepoUrl) -> $SrcDir ..."
    if (Test-Path (Join-Path $SrcDir ".git")) {
        git -C $SrcDir pull --ff-only
    } else {
        if (Test-Path $SrcDir) { Remove-Item -Recurse -Force $SrcDir }
        git clone --depth 1 $RepoUrl $SrcDir
    }
}

Copy-Item -Force (Join-Path $SrcDir "bin\创世.exe") (Join-Path $BinDir "创世.exe")
Copy-Item -Force (Join-Path $SrcDir "bin\创世.exe") (Join-Path $BinDir "genesis.exe")
Copy-Item -Recurse -Force (Join-Path $SrcDir "标准库") $InstallHome
Copy-Item -Recurse -Force (Join-Path $SrcDir "编译器") $InstallHome

Write-Host "[2/3] 配置用户环境变量 PATH 与 VS Code / Cursor 语言扩展..."
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (-not $UserPath) { $UserPath = "" }
if ($UserPath.Split(";") -notcontains $BinDir) {
    $NewPath = if ($UserPath) { "$BinDir;$UserPath" } else { $BinDir }
    [Environment]::SetEnvironmentVariable("Path", $NewPath, "User")
    $env:Path = "$BinDir;$env:Path"
}

foreach ($ExtRoot in @((Join-Path $HOME ".vscode\extensions"), (Join-Path $HOME ".cursor\extensions"))) {
    $ParentDir = Split-Path -Parent $ExtRoot
    if (Test-Path $ParentDir) {
        New-Item -ItemType Directory -Force -Path $ExtRoot | Out-Null
        $TargetExt = Join-Path $ExtRoot "genesis-lang.vscode-genesis-1.0.8"
        if (Test-Path $TargetExt) { Remove-Item -Recurse -Force $TargetExt }
        Copy-Item -Recurse -Force (Join-Path $SrcDir "editors\vscode-genesis") $TargetExt
        Write-Host "  -> 已自动安装语言扩展至：$TargetExt" -ForegroundColor Green
    }
}

Write-Host "[3/3] 安装完成！" -ForegroundColor Green
Write-Host "  Windows 11 原生编译器：$BinDir\创世.exe （别名：genesis.exe）"
Write-Host "  AI MCP 服务配置命令：$BinDir\创世.exe mcp"
Write-Host "  现在即可在新终端运行 '创世.exe 帮助' 立即开始开发！"
