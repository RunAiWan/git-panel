# GitFlow 工作台 · git-panel

同时支持 **Antigravity** 与 **SevMind** 的 Git 分支 / 工作树 / MR / 代码对比侧边栏插件。

- **SevMind（Git URL / 命令行安装）**：`https://github.com/RunAiWan/git-panel`
- **Antigravity（本地部署）**：`npm run deploy:local`
- 支持 **macOS / Windows / Linux**，构建与安装脚本全部为 Node 脚本，不依赖 bash。

---

## 一、在 SevMind 中安装 / 更新

### 方式 A：链接安装（推荐）

打开 **SevMind → 设置 → 插件 → 安装插件**，选择 **Git URL**，粘贴：

```text
https://github.com/RunAiWan/git-panel
```

点击继续并按提示批准插件权限即可。

> 不指定 `#tag` 时 SevMind 会自动使用仓库最新的 `vX.Y.Z` 版本标签（当前如 `v2.0.49`）。
> 也可以固定版本：`https://github.com/RunAiWan/git-panel#v2.0.49`

### 方式 B：命令安装（macOS / Linux / Windows 通用）

```bash
sevmind plugin install https://github.com/RunAiWan/git-panel --json
sevmind plugin enable runaiwan.git-panel --approve <fingerprint> --json
```

Windows（PowerShell 或 CMD）同样使用：

```powershell
sevmind plugin install https://github.com/RunAiWan/git-panel --json
```

若尚未把 `sevmind` 加入 PATH，可使用 SevMind 安装目录下的 `sevmind.cmd` / `sevmind.exe`。

### 更新

- 打开右侧 **GitFlow 工作台** 面板 → 点右上角 **刷新**；
- 远程有新版本时会出现 `🆕 vX.Y.Z` 按钮，点击自动拉取源码并重新构建；
- 或在命令中重新安装/更新：

```bash
sevmind plugin update runaiwan.git-panel --json
```

---

## 二、在 Antigravity 中安装 / 更新

仓库根目录同时保留了 Antigravity 的插件产物：

- `plugin.json`
- `assets/logo.svg`
- `sidecars/git_panel/`（`main.mjs`、`index.html`、`sidecar.json` 等）

### 一键安装脚本（推荐，无需 Node.js）

**macOS / Linux：**

```bash
curl -fsSL https://raw.githubusercontent.com/RunAiWan/git-panel/main/install.sh | sh
```

**Windows（PowerShell，兼容 Win10/11 默认 PowerShell 5.1+）：**

```powershell
irm https://raw.githubusercontent.com/RunAiWan/git-panel/main/install.ps1 | iex
```

脚本会自动下载最新版（优先 git，未安装 git 时使用压缩包），把 `plugin.json`、`assets/`、`sidecars/` 安装到：

- macOS / Linux：`~/.gemini/config/plugins/git-panel`
- Windows：`%USERPROFILE%\.gemini\config\plugins\git-panel`

安装完成后重启 Antigravity 或重开插件面板即可生效。

### 源码安装（git clone + 本地构建）

macOS / Linux 与 Windows（PowerShell / CMD）通用：

```bash
git clone https://github.com/RunAiWan/git-panel.git
cd git-panel
npm install
npm run deploy:local
```

---

## 三、从源码构建（Windows 兼容）

```bash
npm install
npm run typecheck
npm run build:all
```

- `npm run build`：构建 Antigravity 产物（`plugin.json` + `sidecars/`）
- `npm run build:sevmind`：构建 SevMind 产物（`dist/sevmind-plugin/`，并同步根目录 `sevmind-plugin.json` / `main.mjs` / `panel.html`）
- `npm run build:all`：同时构建两端，并同步根目录产物
- Windows 下直接使用 PowerShell 或 CMD 执行以上命令即可，无需额外 shell 工具。

---

## 四、发布新版（维护者）

1. 修改 `package.json`、`plugin.json` 的 `version`（如 `2.0.50`）；
2. 更新 `CHANGELOG.md`；
3. 执行 `npm run build:all`；
4. 提交并推送：

```bash
git add -A
git commit -m "feat: ..."
git tag v2.0.50
git push origin main --tags
```

SevMind 的 Git URL 安装默认取最新 `vX.Y.Z` 标签，因此每次发版请同步更新 `package.json`、根目录 `sevmind-plugin.json` 并打对应 tag。

---

## 目录结构

```text
git-panel/
├── src/
│   ├── shared/           # 前后端共享类型
│   ├── server/           # Node.js 后端（git/worktree/MR/AI/compare/routes 等）
│   └── client/           # Vue 3 + TypeScript 前端
├── scripts/
│   ├── build.mjs         # Antigravity 构建
│   ├── build-sevmind.mjs # SevMind 构建
│   └── deploy.mjs        # Antigravity 本地部署
├── assets/
├── sidecars/git_panel/   # Antigravity 运行产物（已提交）
├── sevmind-plugin.json   # SevMind 清单（根目录，供 Git URL 安装，已提交）
├── main.mjs              # SevMind worker 产物（已提交）
├── panel.html            # SevMind 面板产物（已提交）
├── plugin.json           # Antigravity 清单（已提交）
└── CHANGELOG.md
```
