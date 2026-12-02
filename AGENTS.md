# Personal academic website

This is Qinhan Hou’s personal website, deployed to https://silentstars.github.io/.
The owner selected al-folio. Do not submit personal-site changes to upstream theme repositories.

- Read DESIGN.md before changing the presentation.
- Keep personal content in _pages/, _data/, _bibliography/, and assets/.
- The CV source is cv/general/cv.tex; bin/build_cv.sh compiles it into assets/pdf/cv.pdf. The repository is public: everything else under cv/ (application-specific CVs such as cv/biomedicum_fund/, photos, LaTeX build files) is gitignored and must never be committed.
- Theme runtime is provided by pinned al-folio gems in Gemfile and _config.yml. Keep their plugin lists aligned.
- assets/css/main.scss intentionally overrides the gem entry point only to append _sass/_personal.scss. Track it with the al-folio override audit.
- _plugins/local_style_cache.rb ensures edits to local Sass and theme dependencies invalidate browser CSS caches; keep its regression check passing.
- The accepted NeurIPS 2026 title is “Mitigating Global Feature Collapse in Graph ODEs via Hysteretic Topology Evolution”; arXiv:2604.24293 v2 uses it, and v1 had the earlier “Latent-Hysteresis Graph ODEs” title.
- Workshop papers and extended abstracts must keep their venue and presentation labels.
- The current Helsinki role is Doctoral Researcher, not an earned doctorate.
- No invented publications, awards, blog posts, employment dates, or personal details.
- Run the production Jekyll build and bin/check_site.py before claiming completion.
- Commits use the owner’s Lore protocol: intent first, with decision and verification trailers as useful.
