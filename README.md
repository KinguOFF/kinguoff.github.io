# Kingu's site

This site uses Hugo and the PaperMod theme.

| What you are editing | Where it lives |
| --- | --- |
| About page | `content/about.md` |
| CV | `content/cv.md` |
| Blog posts | `content/posts/<post>.md` |
| Math notes | `content/notes/<topic>/<note>.md` |
| Topic descriptions | `content/notes/<topic>/_index.md` |
| Notes landing page and topic links | `content/notes/_index.md` |
| Archive page | `content/archive.md` |

Give posts and notes a title and date in their YAML front matter. The archive lists them by date. For a new math topic, add its folder and an `_index.md` with a title, then link it from the Notes landing page. To keep an image next to an article, make a folder for the article, call the Markdown file `index.md`, and refer to the image by its filename.

Set `math: true` in the front matter for pages with equations. Use `\(...\)` for inline math and `$$...$$` for display math.

After cloning, run `git submodule update --init` to fetch PaperMod. Run `hugo server -D` to preview locally. GitHub Actions publishes pushes to `main`.
