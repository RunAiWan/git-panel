# 更新日志 (Changelog)

## git-panel v2.0.55 (2026-12-31)
- 去除 MR 目标环境标签勾选时的字重变化与 `transition: all`，消除勾选时标签变宽/“放大”的视觉错觉

## git-panel v2.0.54 (2026-12-31)
- 为 SevMind 插件清单补齐图标（assets/icon.png）与封面图（assets/cover.png），插件详情页展示品牌 Logo 与预览图

## git-panel v2.0.53 (2026-12-31)
- 去除复选框勾选时的外扩光晕与阴影过渡，消除勾选时“放大”的视觉错觉

## git-panel v2.0.52 (2026-12-31)
- 优化自定义复选框：使用内联 SVG 勾号居中绘制，修正勾选标记偏移/偏小问题

## git-panel v2.0.51 (2026-12-31)
- 新增 Antigravity 一键安装脚本：macOS/Linux 使用 `curl | sh`，Windows 使用 `irm | iex`（支持 PowerShell 5.1+，无 Node 环境也可安装）

## git-panel v2.0.50 (2026-12-31)
- 独立仓库化：同时支持 Antigravity 与 SevMind，根目录直接提供 Git URL 安装清单与产物
- 更新检查/一键更新切换到 RunAiWan/git-panel 独立仓库
