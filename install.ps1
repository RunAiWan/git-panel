# GitFlow 工作台 (git-panel) — Antigravity 插件一键安装脚本 (Windows PowerShell 5.1+)
$ErrorActionPreference = 'Stop'

$repo = 'https://github.com/RunAiWan/git-panel.git'
$mirror = "https://ghfast.top/$repo"
$archive = 'https://codeload.github.com/RunAiWan/git-panel/zip/refs/heads/main'
$dest = Join-Path $HOME '.gemini\config\plugins\git-panel'
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('git-panel-install-' + [Guid]::NewGuid().ToString('N'))
$src = $null

try {
  New-Item -ItemType Directory -Force -Path $tmp | Out-Null
  Write-Host '==> 正在获取 GitFlow 工作台 (git-panel) ...'

  $git = Get-Command git -ErrorAction SilentlyContinue
  if ($git) {
    $cloneDir = Join-Path $tmp 'repo'
    & git clone --depth 1 $repo $cloneDir 2>$null
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path (Join-Path $cloneDir 'plugin.json'))) {
      Write-Host '    直连 GitHub 失败，尝试镜像下载...'
      if (Test-Path $cloneDir) { Remove-Item -Recurse -Force $cloneDir }
      & git clone --depth 1 $mirror $cloneDir 2>$null
      if ($LASTEXITCODE -ne 0) {
        throw '无法克隆仓库，请检查网络后重试。'
      }
    }
    $src = $cloneDir
  } else {
    Write-Host '    未检测到 git，改用压缩包下载...'
    $zip = Join-Path $tmp 'git-panel.zip'
    Invoke-WebRequest -UseBasicParsing -Uri $archive -OutFile $zip
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $extracted = Get-ChildItem -Path $tmp -Directory | Where-Object { $_.Name -like 'git-panel-*' } | Select-Object -First 1
    if (-not $extracted) { throw '压缩包内容异常。' }
    $src = $extracted.FullName
  }

  $pluginJson = Join-Path $src 'plugin.json'
  $sidecars = Join-Path $src 'sidecars\git_panel'
  if (-not (Test-Path $pluginJson) -or -not (Test-Path $sidecars)) {
    throw '下载的仓库内容不完整（缺少 plugin.json 或 sidecars\git_panel）。'
  }

  Write-Host "==> 正在安装到 $dest ..."
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  New-Item -ItemType Directory -Force -Path (Join-Path $dest 'assets') | Out-Null
  New-Item -ItemType Directory -Force -Path (Join-Path $dest 'sidecars') | Out-Null
  Copy-Item -Force $pluginJson (Join-Path $dest 'plugin.json')
  $logo = Join-Path $src 'assets\logo.svg'
  if (Test-Path $logo) {
    Copy-Item -Force $logo (Join-Path $dest 'assets\logo.svg')
  }
  Copy-Item -Recurse -Force (Join-Path $src 'sidecars\*') (Join-Path $dest 'sidecars\')

  $manifest = Get-Content -Raw -Encoding UTF8 $pluginJson | ConvertFrom-Json
  $versionText = ''
  if ($manifest.version) { $versionText = " v$($manifest.version)" }
  Write-Host ''
  Write-Host "安装完成！GitFlow 工作台$versionText 已安装到 Antigravity 插件目录。"
  Write-Host '请重启 Antigravity（或重新打开插件面板）生效。'
} catch {
  Write-Host "安装失败：$($_.Exception.Message)" -ForegroundColor Red
  exit 1
} finally {
  if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue }
}
