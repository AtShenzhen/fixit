# Just the Docs 文档站

基于 [Just the Docs](https://just-the-docs.github.io/)（Jekyll 主题）构建的文档站点。

## 目录结构

```
.
├── .github/workflows/pages.yml   # GitHub Actions 构建 + 发布工作流
├── .ruby-version                 # 固定 Ruby 版本
├── Gemfile                       # 依赖（jekyll + just-the-docs）
├── _config.yml                   # 站点配置
├── index.md                      # 首页
└── README.md                     # 本说明
```

## 本地预览（需安装 Ruby 3.3+）

```bash
bundle install
bundle exec jekyll serve
# 打开 http://localhost:4000
```

## 部署到 GitHub Pages（自动化）

1. 把本目录推送到 GitHub 仓库的 `main` 分支（目录结构需在仓库根目录）。
2. 在仓库 **Settings → Pages → Build and deployment → Source** 选择 **GitHub Actions**。
3. 推送后 GitHub Actions 自动执行 `bundle install && jekyll build` 并发布。
4. 站点地址：`https://<用户名>.github.io/<仓库名>/`，可在 **Actions** 页查看构建日志。

> 首次发布可能有最多约 10 分钟延迟。

## 备选：Deploy from a branch

不使用 Actions 时，可在 **Settings → Pages → Source** 选择 **Deploy from a branch**，
分支 `main`、目录 `/ (root)`，由 GitHub 内置 Jekyll 构建自动发布。

## 自定义

- **标题 / 描述**：编辑 `_config.yml` 的 `title` 与 `description`。
- **导航**：给页面 front matter 加 `nav_order` 控制顺序，用子目录组织层级。
- **主题色 / 布局**：编辑 `_config.yml` 的 `color_scheme` 等字段（详见官方文档）。
