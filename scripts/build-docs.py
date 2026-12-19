#!/usr/bin/env python3
"""Builds the pages of the docs from docs/src: `make guide`.

Each page is a file of HTML in docs/src, the text of the page alone. This
puts the bar, the sidebar, the title, the contents of the page and the
links to the pages before and after around it, and writes docs/<page>.html.
The pages and their order are in NAV.
"""

import hashlib
import html
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "docs" / "src"
OUT = ROOT / "docs"

# The sidebar: groups of pages, each a file of docs/src, its title, and
# what it is about in a sentence.
NAV = [
    ("Get started", [
        ("index", "Quickstart",
         "Install dwim, start the model on your machine, and ask it a first question."),
        ("installation", "Installation",
         "What dwim needs to run, and the ways to install it."),
    ]),
    ("Guides", [
        ("local", "Run the model on your own machine",
         "Download the weights, from dwim or from Hugging Face, and run the model on your GPU."),
        ("cloud", "Use a cloud provider",
         "Run the model at OpenRouter, Vercel's AI Gateway or Cerebras."),
        ("server", "Use your own server",
         "Run the model on a vLLM or llama.cpp server of your own."),
        ("headless", "Run dwim in headless mode",
         "Give dwim a prompt from a script, a container or CI, with no one at the terminal."),
        ("sub-agent", "Use dwim as a sub-agent",
         "Have your main agent plan a change and dwim write the code."),
    ]),
    ("Reference", [
        ("models", "Models and providers",
         "The models, where each runs, and the flag and keys of each provider."),
        ("cli", "Command line",
         "Every option of the dwim command."),
        ("shell", "Shell",
         "The commands and keys of the interactive shell."),
        ("files", "Files and environment",
         "The files dwim keeps, its configuration, and the environment variables it reads."),
        ("performance", "Performance",
         "How fast the model reads and writes on your machine."),
    ]),
]

PAGES = [(group, *page) for group, pages in NAV for page in pages]


def stamp(name):
    """The start of the digest of a stylesheet, which its link ends in, so
    that a browser holding an older copy of it asks for the new one."""
    return hashlib.sha256((OUT / name).read_bytes()).hexdigest()[:8]


def href(slug):
    return "./" if slug == "index" else f"{slug}.html"


def sidebar(current):
    rows = []
    for group, pages in NAV:
        rows.append(f"        <p>{group}</p>\n        <ul>")
        for slug, title, _ in pages:
            here = ' aria-current="page"' if slug == current else ""
            rows.append(f'          <li><a href="{href(slug)}"{here}>{title}</a></li>')
        rows.append("        </ul>")
    return "\n".join(rows)


def contents(body):
    headings = re.findall(r'<h2 id="([^"]+)">(.*?)</h2>', body)
    if len(headings) < 2:
        return ""
    rows = "\n".join(
        f'        <li><a href="#{anchor}">{re.sub(r"<[^>]+>", "", title)}</a></li>'
        for anchor, title in headings
    )
    return f"""    <aside class="onpage" aria-label="On this page">
      <p>On this page</p>
      <ul>
{rows}
      </ul>
    </aside>
"""


def neighbour(page, kind, label):
    if page is None:
        return "<span></span>"
    _, slug, title, _ = page
    return (f'<a class="{kind}" href="{href(slug)}">'
            f"<small>{label}</small><b>{title}</b></a>")


def build(at):
    group, slug, title, about = PAGES[at]
    body = (SRC / f"{slug}.html").read_text().rstrip("\n")
    before = PAGES[at - 1] if at > 0 else None
    after = PAGES[at + 1] if at + 1 < len(PAGES) else None
    nav = sidebar(slug)
    return f"""<!DOCTYPE html>
<!-- Built by scripts/build-docs.py from docs/src/{slug}.html: edit that. -->
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{title} · dwim docs</title>
  <meta name="description" content="{html.escape(about, quote=True)}">
  <link rel="icon" href="../hero.png">
  <meta name="color-scheme" content="light dark">
  <link rel="stylesheet" href="bar.css?{stamp("bar.css")}">
  <link rel="stylesheet" href="docs.css?{stamp("docs.css")}">
</head>
<body>
  <header class="topbar">
    <nav class="nav wrap" aria-label="Docs">
      <a class="brand" href="../"><img src="../hero.png" alt="">dwim <span>docs</span></a>
      <div class="nav-links">
        <a href="./" aria-current="page">Docs</a>
        <a class="gh" href="https://github.com/dwim-sh/dwim">GitHub</a>
      </div>
    </nav>
  </header>

  <details class="menu wrap">
    <summary>{group} <span>›</span> {title}</summary>
    <nav class="side" aria-label="Pages">
{nav}
    </nav>
  </details>

  <div class="docs wrap">
    <aside class="side" aria-label="Pages">
{nav}
    </aside>

    <main class="prose">
      <p class="eyebrow">{group}</p>
      <h1>{title}</h1>
      <p class="lede">{about}</p>

{body}

      <nav class="pager" aria-label="Pages before and after">
        {neighbour(before, "prev", "Previous")}
        {neighbour(after, "next", "Next")}
      </nav>
    </main>

{contents(body)}  </div>
</body>
</html>
"""


def main():
    for at, (_, slug, _, _) in enumerate(PAGES):
        name = "index.html" if slug == "index" else f"{slug}.html"
        (OUT / name).write_text(build(at))
        print(f"docs/{name}")


if __name__ == "__main__":
    main()
