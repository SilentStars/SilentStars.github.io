# Qinhan Hou’s academic homepage

Site: https://silentstars.github.io/<br>
Theme: [al-folio](https://github.com/alshedivat/al-folio) · hosted free on GitHub Pages

The local repository lives in `/Users/qinhanhou/Sync/blog`. Edit the content, then commit and push; GitHub rebuilds the site automatically, and changes appear once the deployment in Actions has finished.

## Where to edit content

| What to update | File |
| --- | --- |
| Homepage introduction, research directions, position of the recent-activities section | `_pages/about.md` |
| Publication list and selected papers on the homepage | `_bibliography/papers.bib` |
| Summer schools, posters and other activities | `_data/activities.yml` |
| Teaching and student supervision | `_pages/teaching.md` |
| Web CV | `_data/cv.yml` |
| Downloadable CV (LaTeX source) | `cv/general/cv.tex`, built with `bin/build_cv.sh` |
| Downloadable CV (published PDF) | `assets/pdf/cv.pdf` |
| Email, Scholar, ORCID and GitHub links | `_data/socials.yml` |
| Portrait | `assets/img/qinhan-hou.jpg` |
| Colours and portrait cropping on the web page | `_sass/_personal.scss` |

## Updating the CV

The LaTeX source of the CV is `cv/general/cv.tex`. After editing it, run:

```bash
bin/build_cv.sh
```

This compiles the CV and copies the PDF to `assets/pdf/cv.pdf` (the download link on the site). Remember to update the matching entries in `_data/cv.yml` as well.

This GitHub repository is public. Only `cv/general/cv.tex` is committed from `cv/`; application-specific versions (such as `cv/biomedicum_fund/`), original photos and LaTeX build files stay local and are excluded by `.gitignore`. Do not force-add them with `git add -f`.

## Adding a paper

Copy an existing entry in `_bibliography/papers.bib` and change the title, authors, year, venue and links. `selected = {true}` shows the paper on the homepage; remove the field to keep it off the homepage. Keep statuses such as workshop, extended abstract, accepted main track and preprint clearly labelled.

To give a paper its own page, follow `_pages/2026-11-19-many-solutions-one-answer.md`: put the BibTeX file in `files/` and point to the page from the `website` field of the `papers.bib` entry. Badge colours for new venue abbreviations can be set in `_data/venues.yml`.

The main-track paper uses the new title *Avoiding Feature Collapse in Graph ODEs via Hysteretic Topology Evolution*. arXiv:2604.24293 remains its earlier version, so the corresponding note is kept.

## Writing a blog post

Create `YYYY-MM-DD-title.md` in `_posts/`. Start it like this and write the post below the closing separator:

```yaml
---
layout: post
title: "Post title"
date: 2026-10-25
description: "One-sentence summary"
tags: [graph-learning]
categories: [research]
---
```

The blog currently shows an honest empty state with no sample posts. Content in `_drafts/` is not published.

## Saving and publishing

```bash
cd /Users/qinhanhou/Sync/blog
git add .
git commit -m "Help readers find my latest research"
git push origin master
```

You can also open a file on the GitHub website, click the pencil icon to edit it, and commit there. Deployment status is shown in the repository’s Actions tab.

## Local preview (optional)

This needs Ruby 3.3, Bundler and ImageMagick (`ruby@3.3` and `imagemagick` are installed on this machine through Homebrew):

```bash
export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH" LANG=en_US.UTF-8
bundle install
bundle exec jekyll serve
```

If the build fails with `invalid byte sequence in US-ASCII`, the terminal is not using UTF-8; setting `LANG` as above fixes it.

Open http://localhost:4000/ in a browser. Restart the preview after changing `_config.yml`. Routine content updates do not require these tools locally; GitHub Actions handles the build.

Design conventions are in DESIGN.md; theme provenance and upgrade notes are in THEME.md.
