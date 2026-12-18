# Rachit Bansal — Portfolio

Product and lifecycle marketer in Dublin. Positioning, messaging and go-to-market for B2B SaaS.

**Live site:** https://rachitbansal-pmm.github.io/
**Contact:** brachit281@gmail.com · [LinkedIn](https://www.linkedin.com/in/rachit-bansal-865a0b209/)

## Case studies

| Project | What it shows |
|---|---|
| [Obenan](project/obenan/) | Product marketing and a lifecycle email system for a five-product AI SaaS |
| [Mangalam Worldwide](project/mangalam-worldwide/) | B2B positioning and go-to-market for a stainless steel manufacturer |
| [Glow-Skin Beauty](project/glow-skin-beauty/) | End-to-end D2C launch: 800+ units, ~€4,400 revenue in under four months |
| [Ratna Steeltech](project/ratna-steeltech/) | Product-led positioning for technical B2B buyers |

## Writing

- [Why I Lost the Pitch](writing/why-i-lost-the-pitch/) — Heineken 0.0 in Dublin
- [Why B2B Marketing Is Harder Than It Looks](writing/why-b2b-marketing-is-harder/)

---

## How this site works

Plain HTML and CSS, no build tools. Each page is a folder with an `index.html`, so links look like `/project/obenan/`.

```
index.html                     homepage
project/<name>/index.html      case studies
writing/                       articles
assets/css/style.css           all styling
assets/img/                    images
scripts/images.txt             list of images and where they come from
.github/workflows/pages.yml    publishes the site on every push to main
```

**Editing text:** open the page's `index.html` on GitHub, click the pencil, edit, commit. The site updates in about a minute.

**Images:** on each deploy, `scripts/fetch-images.sh` downloads any image listed in `scripts/images.txt` that isn't already in `assets/img/`. Right now they come from the old Figma site. To make the site fully independent of Figma, download the images once and commit them into `assets/img/` at the same paths.
