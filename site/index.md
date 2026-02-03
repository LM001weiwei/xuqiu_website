# 需求网站（慕课风格原型）

<div class="hero">
  <div class="container">
    <h1>仿慕课平台 — 课程与需求展示</h1>
    <p>这是一个静态原型，展示课程卡片、英雄区与分类入口，适合用来做产品原型与视觉迭代。</p>
    <a class="cta" href="#courses">查看课程</a>
  </div>
</div>

**提示：如果仓库已在 `mkdocs.yml` 中配置 `repo_url` 与 `edit_uri`，页面右上角会显示“在 GitHub 上编辑”。**

## 课程展示 {#courses}

<div class="course-grid">
  <div class="course-card">
    <h3>产品需求实战</h3>
    <p>把需求文档拆解成可交付的迭代，包含故事板、验收标准与示例页面。</p>
    <div class="course-meta">示例页面：<a href="requirements.md">需求总览</a></div>
  </div>

  <div class="course-card">
    <h3>案例：美食频道</h3>
    <p>示例案例页，展示如何把实际案例纳入站点的内容体系。</p>
    <div class="course-meta">示例页面：<a href="案例/美食.md">美食案例</a></div>
  </div>

  <div class="course-card">
    <h3>关于本站</h3>
    <p>演示站点说明、如何本地运行与如何把文档迁移到正式站点。</p>
    <div class="course-meta">示例页面：<a href="README.md">README</a></div>
  </div>
</div>

---

## 本地预览（快速）

```bash
pip install mkdocs-material
mkdocs serve --dev-addr=127.0.0.1:8000
```

打开浏览器访问 http://127.0.0.1:8000 进行实时预览。
