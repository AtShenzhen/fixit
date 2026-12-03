// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

// https://astro.build/config
export default defineConfig({
  // 部署到 GitHub Pages：站点域名 + 仓库子路径
  site: 'https://atshenzhen.github.io',
  base: '/fixit/',
  integrations: [
    starlight({
      title: '我的文档站',
      description: '现代图文教程文档站 Demo（Astro Starlight）',
      // 左上角 logo：浅色主题用黑色、深色主题用白色，保证两种主题下都正常显示
      logo: {
        light: './src/assets/logo-light.svg',
        dark: './src/assets/logo-dark.svg',
        alt: '维修手册',
        replacesTitle: true,
      },
      favicon: '/favicon.svg',
      editLink: { enabled: false },
      lastUpdated: false,
      social: [
        {
          icon: 'github',
          label: 'GitHub',
          href: 'https://github.com/AtShenzhen/fixit',
        },
      ],
      sidebar: [
        {
          label: '手机',
          items: [{ autogenerate: { directory: 'phones' } }],
        },
        {
          label: '平板电脑',
          items: [{ autogenerate: { directory: 'tablets' } }],
        },
      ],
      customCss: ['./src/styles/custom.css'],
    }),
  ],
});
