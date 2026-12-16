# Hieu Dinh — Research website

Personal research website for Hieu Dinh, a Ph.D. student in Chemistry and Chemical Biology at Harvard University.

Website: https://hieudinh112.github.io/

## Files

- `index.html`: complete website, including styles, scripts, and inline illustrations.
- `publications.bib`: the list of publications. The Publications section is built from this file when the page loads, and it is also the downloadable bibliography.
- `.nojekyll`: serves the files directly on GitHub Pages.

## Editing

Edit the biography, research sections and links directly in `index.html`.

To add or change a publication, edit `publications.bib` only. Besides the usual BibTeX fields, each entry can set `kind`, `topic` (methods, reviews or applications), `summary`, `tags`, `equal` (equal-contribution authors) and `hide`; the notes at the top of the file explain them. These display fields are left out of the BibTeX that visitors copy or download.

The page loads `publications.bib` with `fetch`, so open it through a web server (GitHub Pages, or `python3 -m http.server` locally) rather than as a `file://` page. There is no build step or external dependency.

To add a CV, upload `cv.pdf` to the repository root and set `const CV_URL = './cv.pdf';` in `index.html`. Until then, the CV links open an email request.

## GitHub Pages

In Settings → Pages, select Deploy from a branch, choose `main` and `/(root)`, and save.
