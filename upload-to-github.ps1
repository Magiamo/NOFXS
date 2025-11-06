# GitHub 自动上传脚本
# 仓库: https://github.com/Magiamo/NOFXS

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GitHub 自动上传脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Git 是否安装
$gitInstalled = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitInstalled) {
    Write-Host "❌ 错误: 未检测到 Git" -ForegroundColor Red
    Write-Host ""
    Write-Host "请先安装 Git:" -ForegroundColor Yellow
    Write-Host "  1. 访问: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "  2. 下载并安装" -ForegroundColor Yellow
    Write-Host "  3. 重启 PowerShell" -ForegroundColor Yellow
    Write-Host "  4. 重新运行此脚本" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "按回车键退出"
    exit 1
}

Write-Host "✓ Git 已安装" -ForegroundColor Green
Write-Host ""

# 进入项目目录
Set-Location $PSScriptRoot

# 检查是否已经是 Git 仓库
if (-not (Test-Path ".git")) {
    Write-Host "📦 初始化 Git 仓库..." -ForegroundColor Yellow
    git init
    
    Write-Host "🔧 配置 Git 用户信息..." -ForegroundColor Yellow
    $userName = Read-Host "请输入您的 GitHub 用户名 (默认: Magiamo)"
    if ([string]::IsNullOrWhiteSpace($userName)) {
        $userName = "Magiamo"
    }
    
    $userEmail = Read-Host "请输入您的 GitHub 邮箱"
    
    git config user.name $userName
    git config user.email $userEmail
    
    Write-Host "✓ Git 配置完成" -ForegroundColor Green
    Write-Host ""
}

# 检查远程仓库
$remotes = git remote
if ($remotes -notcontains "origin") {
    Write-Host "🔗 添加远程仓库..." -ForegroundColor Yellow
    git remote add origin https://github.com/Magiamo/NOFXS.git
    Write-Host "✓ 远程仓库已添加" -ForegroundColor Green
    Write-Host ""
}

# 显示当前状态
Write-Host "📊 检查文件状态..." -ForegroundColor Yellow
git status --short

Write-Host ""
Write-Host "准备提交的文件:" -ForegroundColor Cyan
git status --short | ForEach-Object { Write-Host "  $_" -ForegroundColor White }
Write-Host ""

# 确认上传
$confirm = Read-Host "是否继续上传到 GitHub? (Y/N)"
if ($confirm -ne "Y" -and $confirm -ne "y") {
    Write-Host "已取消上传" -ForegroundColor Yellow
    exit 0
}

# 添加所有文件
Write-Host ""
Write-Host "📝 添加文件到 Git..." -ForegroundColor Yellow
git add .

# 创建提交
$commitMessage = Read-Host "请输入提交信息 (默认: Initial commit - AI Trading System)"
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = "Initial commit - AI Trading System"
}

Write-Host "💾 创建提交..." -ForegroundColor Yellow
git commit -m $commitMessage

# 设置主分支
Write-Host "🌿 设置主分支为 main..." -ForegroundColor Yellow
git branch -M main

# 推送到 GitHub
Write-Host ""
Write-Host "🚀 推送到 GitHub..." -ForegroundColor Yellow
Write-Host "仓库地址: https://github.com/Magiamo/NOFXS.git" -ForegroundColor Cyan
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  ✅ 上传成功!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "仓库地址: https://github.com/Magiamo/NOFXS" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "其他用户可以通过以下命令克隆:" -ForegroundColor Yellow
    Write-Host "  git clone https://github.com/Magiamo/NOFXS.git" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "  ❌ 上传失败" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "可能的原因:" -ForegroundColor Yellow
    Write-Host "  1. 仓库不存在，请先在 GitHub 上创建仓库" -ForegroundColor White
    Write-Host "  2. 没有访问权限，请检查 GitHub 登录状态" -ForegroundColor White
    Write-Host "  3. 网络连接问题" -ForegroundColor White
    Write-Host ""
    Write-Host "建议使用 GitHub Desktop 进行首次推送" -ForegroundColor Yellow
    Write-Host "下载地址: https://desktop.github.com/" -ForegroundColor Cyan
    Write-Host ""
}

Read-Host "按回车键退出"
