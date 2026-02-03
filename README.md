# 需求网站（MkDocs）

本仓库用于托管一个**需求网站**，展示与汇总产品需求与示例页面。

- 框架：**MkDocs**（轻量、易用，推荐 `mkdocs-material` 主题）
- 文档目录：`site/`（所有页面为 Markdown，编码要求：UTF-8 with BOM）
- 语言：中文为主

本地预览（快速）：

```bash
pip install mkdocs mkdocs-material
mkdocs serve --dev-addr=127.0.0.1:8000
```

一键预览（推荐，Windows）：

```powershell
# 通过 Powershell 在项目根目录运行：
PowerShell -ExecutionPolicy Bypass -File .\scripts\preview.ps1
```

一键预览（macOS / Linux）：

```bash
# 通过 bash 在项目根目录运行：
bash ./scripts/preview.sh
# 或先赋予可执行权限再运行：
chmod +x ./scripts/preview.sh && ./scripts/preview.sh
```

一键预览（通用，Node / 脚本化）：

```bash
npm run preview
```

构建静态站点：

```bash
# 将生成的静态文件输出到 public/（与 GitHub Actions 部署一致）
mkdocs build -d public
```

部署：仓库包含 `.github/workflows/deploy.yml`，使用 GitHub Actions 将 `public/` 目录发布到 GitHub Pages（gh-pages）。无需额外 secrets，Actions 使用内置 `GITHUB_TOKEN` 发布。

如何编辑文档（在线 / 本地）

- 在线（推荐、快捷）: 在站点页面右上角点击 **Edit on GitHub**（铅笔图标），在 GitHub 上直接编辑 Markdown，提交到新分支并发起 PR。提交时请确保：
  - 文件编码：**UTF-8 with BOM**
  - 文档语言：中文为主
  - PR 描述包含本地预览步骤（例如：`mkdocs serve`）和受影响页面列表

- 本地编辑：
  1. 克隆仓库并新建分支
  2. 在 `site/` 下修改或新增 `*.md` 文件
  3. 本地预览：
     ```bash
     pip install mkdocs mkdocs-material
     mkdocs serve --dev-addr=127.0.0.1:8000
     ```
  4. 构建验证：`mkdocs build -d public`
  5. 提交并推送分支，发起 PR

编码/风格要求（必须遵守）：
- 所有文档与变更说明使用中文。
- 站点界面语言：中文（已在 MkDocs 主题中设置）。
- 所有新增或修改的文件请保存为 **UTF-8 with BOM** 编码。
- 静态资源（图片等）放在 `site/assets/` 下，并使用相对路径引用。

如需我把现有 `Claude.md` 的内容拆分为页面并完善导航，我可以继续生成 `site/requirements.md`、示例页面与部署配置。