# Davidson DataFest

## About

This repository stores source code for Davidson College's DataFest website.

DataFest is an annual data science hackathon sponsored by the American Statistical Association (ASA). Davidson's DataFest is organized by the Department of Data Science with sponsorship from local companies and other organizations.

This project is a Quarto website developed in RStudio. Quarto documents (`.qmd` files) render into the `docs/` subfolder.

## Editing content

Most yearly updates don't require touching the page layout:

| What | Where |
|---|---|
| Event year, dates, location, registration link, contact email | `datafest:` block in `_quarto.yml` (the navbar's *Register now* link sits just below it) |
| Registration deadlines bar (top of every page) | `announcement:` block in `_quarto.yml`. Each message carries a `data-until` time; `_includes/announcement.html` shows the first one that hasn't expired and removes the bar after the last deadline. Update the wording and dates each year. |
| Countdown target (kickoff date and time) | `data-target` on `#df-countdown` in `index.qmd` |
| Sponsor logos | `sponsors.yaml` (transparent PNGs in `img/sponsors/`; they're shown as white silhouettes). The "Thank you to our DataFest 2026 sponsors" label above them is in `index.qmd`; update its year when the logos change over. |
| Campus partners (Davidson departments and offices) | `partners.yml` (shown as text under the organizing committee) |
| ASA credit | the *About* section of `index.qmd` |
| Rotating testimonials | `testimonials.yml` |
| Organizing committee | `committee.yml`. Give each person a `group` ("Faculty & Staff" or Students) and, for faculty and staff, their department or office as `role`; groups always appear in that order, and a group with nobody in it is hidden. |
| FAQ | `accordion:` block in the front matter of `index.qmd` |
| Location and detailed schedule | the *The weekend* section of `index.qmd` (the previous year's schedule is commented out there, ready to adapt) |

The look is defined in `styles.scss` (a dark theme on top of Bootswatch *Darkly*, using the same Davidson palette and typefaces as the sponsor packet). Sponsor and testimonial markup lives in the listing templates in `_templates/`, and the home page's interactive bits (countdown, carousel, hero animation) are in `_includes/home-scripts.html`.

## Deployment

`.github/workflows/publish.yml` renders the site on every push to `main`, then publishes `docs/` into the `datafest/` subfolder of [`DavidsonCollege-DataScience/datasci-hub`](https://github.com/DavidsonCollege-DataScience/datasci-hub). That hub repo is the only one that deploys to the shared `datasci.davidson.edu` Azure Static Web App — see its README for why (Azure SWA deploys fully replace the app's content, so multiple repos deploying straight to it would clobber each other) and for the one-time secret setup (`HUB_REPO_PUSH_TOKEN`, a fine-grained PAT scoped to just that repo).

The site is served from `https://datasci.davidson.edu/datafest` (a subpath, not the domain root) — `_quarto.yml`'s `site-url` reflects that, and internal asset paths in site-wide config (e.g. the footer logo) are relative rather than root-absolute so they resolve correctly under that subpath.