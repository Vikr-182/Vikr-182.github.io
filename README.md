# vikr-182.github.io

Personal website of Vikrant Dewangan, built with [al-folio](https://github.com/alshedivat/al-folio) (Jekyll).

## Where things live

| What | File |
| --- | --- |
| Bio, photo, homepage settings | `_pages/about.md` |
| News items | `_news/` (one file per item) |
| Publications | `_bibliography/papers.bib` (preview images in `assets/img/publication_preview/`) |
| Co-author and venue links | `_data/coauthors.yml`, `_data/venues.yml` |
| Projects | `_projects/` |
| Blog posts | `_posts/` (one file per post, named `YYYY-MM-DD-title.md`) |
| Social links | `_data/socials.yml` |
| Site settings | `_config.yml` |
| Accent colour | `_sass/_themes.scss` |

## Run locally

```bash
bundle install
bundle exec jekyll serve --config _config.yml,_config.local.yml
```

`_config.local.yml` turns off responsive image generation, which needs ImageMagick. Remove it from the command if ImageMagick is installed.

## Deploy

Pushing to `master` runs `.github/workflows/deploy.yml`, which builds the site and publishes it to the `gh-pages` branch. In the repository's Pages settings, set the source to the `gh-pages` branch.
