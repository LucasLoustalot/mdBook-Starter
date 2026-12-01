# mdBook-Starter

A Dockerized starter template for [mdBook](https://rust-lang.github.io/mdBook/) pre-configured with callouts, LaTeX math, Mermaid diagrams with zoom, rich embeds, and strict broken-link validation.

## Features

- **Core Engine:** `mdbook` (`0.5.4`)
- **Admonitions:** [`mdbook-callouts`](https://crates.io/crates/mdbook-callouts) (`0.3.0`) — GitHub/Obsidian-style callout blocks (`[!NOTE]`, `[!TIP]`, `[!WARNING]`, etc.)
- **Math Rendering:** [`mdbook-katex`](https://crates.io/crates/mdbook-katex) (`0.10.0`) — Server-side inline (`$...$`) and display (`$$...$$`) math via KaTeX
- **Diagrams:** [`mdbook-mermaid`](https://crates.io/crates/mdbook-mermaid) (`0.17.1`) — Flowcharts, sequence diagrams, and graphs with interactive pan/zoom (`mermaid-zoom.js`)
- **Rich Embeds:** [`mdbook-embedify`](https://crates.io/crates/mdbook-embedify) (`0.3.1`) — Embed YouTube videos, CodePens, Gists, and more using `{% embed ... %}` tags
- **Link Validation:** [`mdbook-linkcheck2`](https://crates.io/crates/mdbook-linkcheck2) (`0.13.0`) — Enforces valid internal and external links during build (`warning-policy = "error"`)
- **Production Container:** Multi-stage `Dockerfile` building in `rust:trixie` and serving static files via `httpd:2.4.71`

## Quick Start

### Run with Docker Compose

Build the book and start the Apache server on port `80`:

```bash
docker compose up --build
```

Once running, open the book at:

```text
http://localhost
```

### Build with Docker Only

```bash
docker build -t mdbook-starter .
docker run --rm -p 80:80 mdbook-starter
```

## Configuration Notes

* **Subpath Hosting:** The `Dockerfile` copies compiled HTML from `/md/book/html/` into `/usr/local/apache2/htdocs/mdbook/`, serving the site under `/mdbook/`.
* **Strict Link Checking:** `[output.linkcheck2]` is configured with `warning-policy = "error"` and `traverse-parent-directories = true`. Any broken link will fail the Docker build.
