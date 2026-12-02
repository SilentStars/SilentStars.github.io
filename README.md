# Qinhan Hou 的学术主页

网址：https://silentstars.github.io/<br>
主题：[al-folio](https://github.com/alshedivat/al-folio) · GitHub Pages 免费托管

本地仓库放在 `/Users/qinhanhou/Sync/blog`。修改文字后提交并推送，GitHub 会自动更新网站；一般等 Actions 中的部署完成后就能看到。

## 内容改哪里

| 想更新的内容 | 文件 |
| --- | --- |
| 首页简介、研究方向、近期活动区的位置 | `_pages/about.md` |
| 论文列表和首页精选论文 | `_bibliography/papers.bib` |
| 暑校、poster 等活动 | `_data/activities.yml` |
| 教学和指导学生 | `_pages/teaching.md` |
| 网页版 CV | `_data/cv.yml` |
| 供下载的 CV（LaTeX 源文件） | `cv/general/cv.tex`，用 `bin/build_cv.sh` 生成 |
| 供下载的 CV（发布的 PDF） | `assets/pdf/cv.pdf` |
| 邮箱、Scholar、ORCID、GitHub 链接 | `_data/socials.yml` |
| 个人照片 | `assets/img/qinhan-hou.jpg` |
| 配色和照片的网页显示比例 | `_sass/_personal.scss` |

## 更新 CV

CV 的 LaTeX 源文件在 `cv/general/cv.tex`。修改后运行：

```bash
bin/build_cv.sh
```

它会编译 CV，并把 PDF 复制到 `assets/pdf/cv.pdf`（网站上的下载链接）。别忘了同步 `_data/cv.yml` 中对应的经历。

这个 GitHub 仓库是公开的。`cv/` 里只有 `cv/general/cv.tex` 会被提交；针对具体申请的版本（如 `cv/biomedicum_fund/`）、原始照片和 LaTeX 中间文件都只保存在本地，由 `.gitignore` 排除。不要用 `git add -f` 强制添加它们。

## 加一篇论文

在 `_bibliography/papers.bib` 里复制一个现有条目，改标题、作者、年份、会议和链接即可。`selected = {true}` 会把它展示在首页；不想放首页就删掉该字段。Workshop、extended abstract、accepted main track、preprint 等状态请保留清楚。

如果想给论文一个详情页，可以参考 `_pages/2026-11-19-many-solutions-one-answer.md`，把 BibTeX 文件放到 `files/`，再在 `papers.bib` 条目里用 `website` 字段指向它。新的会议缩写可以在 `_data/venues.yml` 里设置徽章颜色。

主会论文使用新标题 *Avoiding Feature Collapse in Graph ODEs via Hysteretic Topology Evolution*。arXiv:2604.24293 仍是较早版本，因此保留相应说明。

## 写博客

在 `_posts/` 新建 `YYYY-MM-DD-title.md`。开头可以这样写，之后在分隔线下写正文：

```yaml
---
layout: post
title: "文章标题"
date: 2026-10-25
description: "一句话介绍"
tags: [graph-learning]
categories: [research]
---
```

博客目前留有真实的空状态，没有填充示例文章。`_drafts/` 中的内容不会发布。

## 保存并发布

```bash
cd /Users/qinhanhou/Sync/blog
git add .
git commit -m "Help readers find my latest research"
git push origin master
```

也可以直接在 GitHub 网页上打开相应文件，点铅笔编辑，再提交。部署状态见仓库的 Actions 标签。

## 本地预览（可选）

使用 Ruby 3.3、Bundler 和 ImageMagick（本机已通过 Homebrew 安装 `ruby@3.3` 和 `imagemagick`）：

```bash
export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH" LANG=en_US.UTF-8
bundle install
bundle exec jekyll serve
```

如果构建时出现 `invalid byte sequence in US-ASCII`，说明终端不是 UTF-8 环境，设置上面的 `LANG` 即可。

浏览器打开 http://localhost:4000/。修改 `_config.yml` 后需要重启预览。正常更新内容不需要在电脑上安装这些工具，GitHub Actions 会负责构建。

设计约定见 DESIGN.md；主题来源和更新说明见 THEME.md。
