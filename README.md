# 我的文档站（Astro Starlight）

现代图文教程文档站 Demo，基于 [Astro Starlight](https://starlight.astro.build/)。

## 目录结构

```
.
├── .github/workflows/pages.yml   # GitHub Actions 构建 + 发布工作流
├── astro.config.mjs              # 站点 / 子路径 / 侧边栏配置
├── package.json                  # npm 脚本与依赖
├── src/content/docs/             # 多级分类内容（MDX）
│   ├── index.mdx                 # 首页
│   ├── phones/                   # 手机 → 各OS → 品牌/型号
│   └── tablets/                  # 平板电脑 → iPad/安卓平板
├── src/content.config.ts         # 内容集合 schema
├── src/styles/custom.css         # 自定义样式
└── public/img/                   # 插图
```

## 本地开发

```bash
npm install
npm run dev        # http://localhost:4321
```

## 部署到 GitHub Pages（自动化）

1. 推送到 `main` 分支。
2. 仓库 **Settings → Pages → Source** 选择 **GitHub Actions**。
3. GitHub Actions 自动 `npm ci && npm run build` 并发布。
4. 站点地址：`https://atshenzhen.github.io/fixit/`。

> `astro.config.mjs` 中已设 `site` 与 `base: '/fixit/'`，子路径部署链接不会错。

## 内容扩展

- 在 `src/content/docs/` 下新建文件夹即自动成为侧边栏分组（`autogenerate`）。
- 使用内置组件：`<Card>`、`<Tabs>`、`<Steps>`、`<LinkCard>`、`:::note` 等。
