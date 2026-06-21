# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

AI engineer interview preparation knowledge base. Static HTML pages, no build system. Each topic is a numbered folder with `index.html` (Surface: Jay Alammar-style visual walkthrough) and optionally `deep.html` (Deep: math, implementation, interview Q&A). The root `index.html` is the topic grid/index.

## Preview

```bash
python3 -m http.server 8080
# open http://localhost:8080
```

## Architecture

```
index.html              ← topic grid (inline styles for grid layout only)
assets/style.css        ← shared dark-theme stylesheet (all component classes)
NN_topic_name/
  index.html            ← Surface page (visual walkthrough, SVG diagrams, concrete examples)
  deep.html             ← Deep page (optional; math, code, interview questions)
```

## Content Rules

- **Audience**: Senior AI engineer targeting OKX Agent Platform / Omio Lead AI Engineer. Not beginner content.
- **Style**: Jay Alammar "Illustrated Transformer" approach. Story-driven, step-by-step. One knowledge point per page.
- **Depth levels**: Surface = zero-formula visual walkthrough with inline SVGs and concrete numbers. Deep = math, pseudocode, interview questions, refuted claims.
- **Information density**: High. No filler, no meta-descriptions, no "in this article we will discuss".
- **Perspective**: Agent developer ("对你搭 agent 意味着什么"), not model trainer.
- **Cutting-edge**: Cover 2025-2026 state-of-art (SubQ architectures, GRPO, MLA, etc.), not just basics.
- **Workflow**: Research first (latest papers, arxiv, verified claims), then write content.

## HTML Conventions

- All pages link `../assets/style.css` for shared styles.
- SVG diagrams are inline (not external files). Color coding: Input/green, Q/red, K/orange, V/blue, Output/purple, Position/pink.
- Key CSS classes: `.step`, `.step-label`, `.fig`, `.fig-wide`, `.callout`, `.key-point`, `.comparison` (table), `.interview-qa`, `.math`, `.code-block`, `.diagram`, `.two-col`, `.timeline`, `.concept`.
- Breadcrumb nav at top, `.depth-toggle` link between surface/deep.
- Tags: `.tag-surface`, `.tag-deep` on header.

## Impeccable Hook

Active linter hooks flag: gradient-text on h1, side-tab borders, em-dash overuse (keep under ~15 in body text), numbered-section-markers (false positive on topic numbers in index.html).
