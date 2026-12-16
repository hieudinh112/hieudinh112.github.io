# Hieu Dinh’s academic website

[hieudinh112.github.io](https://hieudinh112.github.io/) uses the Academic Pages Jekyll theme. The pinned theme revision in `_config.yml` supports GitHub Pages’ built-in branch deployment.

## Editing the site

- Edit the biography in `_pages/about.md`, research in `_pages/research.md`, and education in `_pages/cv.md`.
- Edit the sidebar, email, academic profiles, and CV link in `_config.yml`.
- Add or edit a Markdown file in `_publications/` for each work. Use the author order and equal-contribution marks as they should appear. The `position` property controls display order. Use a smaller number to place a work first. The topic can be `methods`, `reviews`, or `applications`.
- Each entry’s `bibtex` block supplies both the individual citation and the downloadable bibliography. The homepage shows the first three works.
- The existing CV link opens an email request. To publish a CV later, add a PDF to the repository and update the link and its label in the CV page.

## Preview and publication

For a local preview, run `bundle install` followed by `bundle exec jekyll serve`. Open the local address printed by Jekyll.

GitHub Pages builds the site from the root of `main`. The homepage accepts the original `/#publications` and `/#research` links.

The theme is [Academic Pages](https://github.com/academicpages/academicpages.github.io), derived from Minimal Mistakes. Its license is in `LICENSE-Academic-Pages`.
