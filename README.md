# silentstars.github.io

Source of [Qinhan Hou’s academic homepage](https://silentstars.github.io/). Qinhan is a doctoral researcher at the University of Helsinki working on graph learning, reasoning in language models, and learning from biological signals.

The site is built with [Jekyll](https://jekyllrb.com/) and the [al-folio](https://github.com/alshedivat/al-folio) theme, and GitHub Actions deploys it to GitHub Pages on every push to `master`.

## What is where

| Content | Location |
| --- | --- |
| Pages (home, publications, activities, teaching, CV) | `_pages/` |
| Publication list | `_bibliography/papers.bib` |
| Web CV, activities and profile links | `_data/` |
| PDF CV and its LaTeX source | `assets/pdf/cv.pdf`, `cv/general/cv.tex` |
| Site styles on top of the theme | `_sass/_personal.scss` |

## Building locally

Requires Ruby 3.3, Bundler and ImageMagick.

```bash
bundle install
bundle exec jekyll serve
```

The site is then available at http://localhost:4000/.

## Credits

The theme is [al-folio](https://github.com/alshedivat/al-folio) by Maruan Al-Shedivat and contributors. The MIT license in [LICENSE](LICENSE) covers the theme starter; see [THEME.md](THEME.md) for details.
