# How to build the slides

The slides are written in Markdown and rendered with [Marp](https://marp.app/).
The source is [`slides/SKGs_slides.md`](../slides/SKGs_slides.md); images referenced in the slides live next to it in `slides/`.

## Prerequisites

- [Node.js](https://nodejs.org/) (version 18 or newer), which provides `npx`
- For PDF/PPTX export: a Chromium-based browser (Chrome, Chromium or Edge); Marp CLI uses it for rendering

Marp CLI does not need to be installed globally, `npx` downloads it on first use. Alternatively, install it once:

```bash
npm install -g @marp-team/marp-cli
```

and replace `npx @marp-team/marp-cli@latest` with `marp` in the commands below.

## Build locally

Run all commands from the repository root.

The slides contain raw HTML (e.g. `<figure>`, `<img>`), so always pass `--html`.

### HTML

```bash
npx @marp-team/marp-cli@latest slides/SKGs_slides.md --html -o slides/SKGs_slides.html
```

Open `slides/SKGs_slides.html` in a browser. The HTML file references the images relative to `slides/`, so keep it in that folder.

### PDF

```bash
npx @marp-team/marp-cli@latest slides/SKGs_slides.md --html --pdf --allow-local-files -o slides/SKGs_slides.pdf
```

`--allow-local-files` is needed so that the browser can embed the local images into the PDF.

### PowerPoint

```bash
npx @marp-team/marp-cli@latest slides/SKGs_slides.md --html --pptx --allow-local-files -o slides/SKGs_slides.pptx
```

### Live preview while editing

```bash
npx @marp-team/marp-cli@latest slides/SKGs_slides.md --html --watch --preview
```

or use the [Marp for VS Code](https://marketplace.visualstudio.com/items?itemName=marp-team.marp-vscode) extension (enable *Markdown › Marp: Enable HTML* in the settings so that the HTML in the slides is rendered).

The generated `.html`, `.pdf` and `.pptx` files in `slides/` are ignored by git (see [`.gitignore`](../.gitignore)).

## Deployment to GitHub Pages

The slides are built and deployed automatically by the workflow [`.github/workflows/deploy-slides.yml`](../.github/workflows/deploy-slides.yml):

- It runs on every push to `main` that changes something in `slides/` (or the workflow itself), and can be started manually from the *Actions* tab (*Build and deploy slides* → *Run workflow*).
- It copies all assets from `slides/` to `dist/`, renders `slides/SKGs_slides.md` to `dist/index.html` and publishes `dist/` to GitHub Pages.

The slides are then available at <https://ssciwr.github.io/semantic-knowledge-graphs-course/>.

### One-time setup

In the repository on GitHub, go to *Settings* → *Pages* and set *Source* to **GitHub Actions**. Without this, the deploy step fails.

### Test the Pages build locally

```bash
mkdir -p dist
rsync -a --exclude '*.md' slides/ dist/
npx @marp-team/marp-cli@latest slides/SKGs_slides.md --html -o dist/index.html
```

Then open `dist/index.html` in a browser.
