# Hieu Dinh — research website

Source for https://hieudinh112.github.io/, built with [al-folio](https://github.com/alshedivat/al-folio) (Jekyll).

## Where things live

| What                                                                       | File                       |
| -------------------------------------------------------------------------- | -------------------------- |
| Publications (Publications page and the selected papers on the About page) | `_bibliography/papers.bib` |
| Bio and research summary                                                   | `_pages/about.md`          |
| CV page (its publication list is built from `papers.bib` automatically)    | `_data/cv.yml`             |
| Email, Google Scholar, ORCID, GitHub links                                 | `_data/socials.yml`        |
| Site name, URL and features                                                | `_config.yml`              |

### Adding a paper

Add a BibTeX entry to `_bibliography/papers.bib` and push. It appears on the Publications page and the CV page (`_plugins/cv_publications_from_bib.rb` copies it into the CV at build time). Useful extra fields:

- `abbr = {JCP}`: the badge next to the paper
- `selected = {true}`: also show it on the About page
- `bibtex_show = {true}`: show a Bib button
- `arxiv = {2509.16460}`, `doi = {...}`, `pdf = {file.pdf}` (from `assets/pdf/`): link buttons
- Put `*` after a last name (`Dinh*, Hieu Q.`) and add `annotation = {* Equal contribution}` for equal contribution

### Photo and CV PDF

- Photo: add `assets/img/prof_pic.jpg` and set `image: prof_pic.jpg` in `_pages/about.md`.
- CV PDF: add `assets/pdf/cv.pdf` and set `cv_pdf: /assets/pdf/cv.pdf` in `_pages/cv.md` (and uncomment it in `_data/socials.yml`).

## Deployment

Every push to `main` runs the **Deploy site** workflow, which builds the site into the `gh-pages` branch.

One-time setup:

1. Settings → Actions → General → Workflow permissions: **Read and write permissions**.
2. Settings → Pages → Build and deployment: **Deploy from a branch**, branch **gh-pages**, folder **/(root)**.

## Running locally

```bash
bundle install
bundle exec jekyll serve   # http://localhost:4000/
```

See `docs/` for al-folio's full documentation.
