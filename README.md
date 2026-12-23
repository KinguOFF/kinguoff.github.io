# LucaF's site

The site uses Hugo with local templates in `layouts/` and styles in `assets/style.css`. Run `hugo server -D` to preview locally. GitHub Actions publishes pushes to `main`.

| What you are editing | Where it lives |
| --- | --- |
| About page | `content/_index.md` |
| Blog posts | `content/notes/<post>.md` |
| Math notes | `content/notes/<topic>/<note>.md` |
| Topic descriptions | `content/notes/<topic>/_index.md` |
| Notes landing page | `content/notes/_index.md` |
| Archive page | `content/archive.md` |

Give posts and notes a title and date. The homepage and Notes page list notes and posts together, newest first. The archive is a draft. For a new math topic, add its folder and an `_index.md` with a title. To keep an image next to an article, make a folder for the article, call the Markdown file `index.md`, and refer to the image by its filename.

## Writing math

To turn a LaTeX document into a post, install [Pandoc](https://pandoc.org/installing.html) and run this from the repository root. Choose a new output filename.

```sh
pandoc my-note.tex -f latex -t markdown --standalone --wrap=none \
  --lua-filter=scripts/hugo-note.lua -o content/notes/my-note.md
```

The filter formats equations for Hugo and fills in a missing title or date using the filename and today's date. Preview with `hugo server -D` and check any figures or cross-references before publishing.

Hugo renders TeX to MathML at build time. Use `\(...\)` inline and `$$` on separate lines for a displayed equation. See `content/notes/jason_containers.md` or start with this example.

```markdown
---
title: Geometric Series
date: 2026-12-22
---

For \(|r| < 1\), the series converges.

$$
\sum_{k=0}^{\infty} r^k = \frac{1}{1-r}.
$$
```
