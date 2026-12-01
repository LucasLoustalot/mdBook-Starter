# mdBook Starter — Feature Showcase

Sample **mdBook Starter**.

This page demonstrates every standard Markdown feature, preprocessor plugin, and build check configured in this configuration.


## 1. Standard Markdown & Code Blocks

Standard formatting includes **bold**, *italic*, ~~strikethrough~~, `inline code`, and [internal links](#2-callouts-mdbook-callouts-030) validated by `mdbook-linkcheck`.

### Code Block

```rust
fn main() {
    let features = vec!["callouts", "embedify", "katex", "mermaid", "linkcheck"];
    for (i, feature) in features.iter().enumerate() {
        println!("{}. Enabled: {}", i + 1, feature);
    }
}
```

### Tables & Task Lists

| Plugin | Version | Purpose |
| --- | --- | --- |
| `mdbook-callouts` | `0.3.0` | GitHub/Obsidian-style admonition blocks |
| `mdbook-embedify` | `0.3.1` | Rich media embeds (YouTube, CodePen, etc.) |
| `mdbook-katex` | `0.10.0` | Fast LaTeX math rendering |
| `mdbook-mermaid` | `0.17.1` | Diagrams and flowcharts with zoom support |
| `mdbook-linkcheck` | `0.7.7` | Strict broken-link enforcement (`warning-policy = "error"`) |

* [x] Multi-stage Docker build (`rust:trixie` $\rightarrow$ `httpd:2.4.71`)
* [x] Subpath deployment (`/usr/local/apache2/htdocs/mdbook/`)
* [ ] Add custom CSS styling

---

## 2. Callouts (`mdbook-callouts 0.3.0`)

`mdbook-callouts` transforms blockquotes starting with `[!TYPE]` into styled admonitions.

> [!NOTE]
> Highlights information that users should take into account, even when skimming.

> [!TIP]
> Optional information to help a user be more successful. Because `mermaid-zoom.js` is loaded in `additional-js`, you can click and zoom into any Mermaid diagram below.

> [!IMPORTANT]
> Crucial information necessary for users to succeed. Your `book.toml` sets `warning-policy = "error"` under `[output.linkcheck]`, meaning any dead link will fail the `docker build`.

> [!WARNING]
> Critical content demanding immediate user attention due to potential risks.

> [!CAUTION]
> Negative potential consequences of an action.

---

## 3. Math Rendering (`mdbook-katex 0.10.0`)

`mdbook-katex` renders mathematical expressions server-side at build time using KaTeX.

### Inline Math

The mass-energy equivalence is $E = mc^2$.

### Display Math

$$\int_{-\infty}^{\infty} e^{-x^2} \, dx = \sqrt{\pi}$$

$$\nabla \times \mathbf{B} = \mu_0 \left( \mathbf{J} + \varepsilon_0 \frac{\partial \mathbf{E}}{\partial t} \right)$$

---

## 4. Diagrams (`mdbook-mermaid 0.17.1` + Zoom)

With `mdbook-mermaid` and `mermaid-zoom.js` configured, diagrams render directly from fenced `mermaid` blocks and support interactive panning/zooming.

### Build & Deployment Pipeline

```mermaid
flowchart LR
    A[Markdown & book.toml] --> B[Stage 1: rust:trixie]
    B --> C{mdbook build}
    C -->|Preprocessors| D[Callouts / Embedify / KaTeX / Mermaid]
    C -->|Renderer| E[HTML Output + Linkcheck]
    E -->|COPY --from=builder| F[Stage 2: httpd:2.4.71]
    F --> G[http://localhost:80/mdbook/]

```

### Request Sequence

```mermaid
sequenceDiagram
    actor User
    participant Compose as Docker Compose (:80)
    participant Apache as httpd:2.4.71
    User->>Compose: GET /mdbook/
    Compose->>Apache: Forward to port 80
    Apache-->>User: Serve static HTML + mermaid-zoom.js

```

---

## 5. Rich Media Embeds (`mdbook-embedify 0.3.1`)

`mdbook-embedify` uses custom Liquid-like tags (`{% embed ... %}`) to embed external content cleanly without raw HTML `<iframe>` boilerplate.

### YouTube Video

{% embed youtube id="dQw4w9WgXcQ" %}

---

## 6. Link Verification (`mdbook-linkcheck 0.7.7`)

Your configuration enforces strict link validation across the book and parent directories:

```toml
[output.linkcheck]
traverse-parent-directories = true
warning-policy = "error"
```

* **Internal anchor link:** [Jump back to Top](https://www.google.com/search?q=%23mdbook-starter--feature-showcase)
* **Repository link:** [View Source on GitHub](https://github.com/LucasLoustalot/mdBook-Starter)
* **Parent directory traversal:** Links referencing `../README.md` or `../docker-compose.yml` are resolved accurately during `mdbook build` because `traverse-parent-directories = true` is active.
