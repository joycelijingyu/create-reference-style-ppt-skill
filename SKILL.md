---
name: create-reference-style-ppt
description: Create polished, editable PowerPoint decks from existing slide copy plus screenshots, images, PDFs, or PPT templates used as visual references. Use when Codex must preserve or adapt the user's content while matching a reference visual language, generate multi-page preview images before the final deck, create multiple visual variants with unchanged content, or rebuild a presentation with content-aware layouts and render-based QA.
---

# Create Reference-Style PPT

Create an editable deck whose visual system comes from the reference while every slide layout serves the supplied content. Treat “same style” as a design-language constraint, not permission to repeat one picture or copy watermarks, brands, or template text.

Use the built-in `Presentations` skill for authoring and validation. Use `imagegen` only for raster illustrations or image transformations that materially improve the deck.

## Route the request

1. Identify the content source: pasted copy, PDF, DOCX, prior PPTX, spreadsheet, or mixed materials.
2. Identify the visual source:
   - Source PPTX: follow it as the template through the presentation skill's template-following route.
   - Screenshots or images: extract a new design system and build from scratch.
   - Several references: infer the shared system; do not collage conflicting styles.
3. Determine the requested stage:
   - Preview only: render images, not a downloadable deck.
   - Final deck: create an editable PPTX and validate every slide.
   - New visual variant: freeze the content ledger, then change only the design system and layout treatment.

## Build the content ledger

Before designing, record every slide's narrative job, title, essential copy, evidence, and required output. Preserve all claims, numbers, qualifications, and calls to action unless the user authorizes rewriting.

If a source PDF or document contains labels such as “第1页…第13页,” treat those labeled logical slides as authoritative even when the physical file has fewer pages because several logical slides were combined during export.

Give each slide one primary claim. Shorten copy only when needed for legibility, and retain the original meaning. Never invent statistics, customers, results, testimonials, or production capabilities.

Flag uncited statistics, unsupported outcomes, contradictory headers, and ambiguous wording before final delivery. Do not silently “correct” them when the user has asked to keep content unchanged. If one logical slide cannot remain legible, ask whether it may be split; otherwise group and summarize without changing the claim.

Read [references/layout-patterns.md](references/layout-patterns.md) when mapping content types to layouts.

## Extract the visual system

Inspect every reference image at full resolution. Record:

- background rhythm and light/dark alternation
- primary, secondary, neutral, and accent colors
- title weight, scale, case, alignment, and line breaks
- grid, margins, spacing, and asymmetry
- card, rule, pill, arc, image, and page-number treatment
- photo or illustration treatment
- recurring decorative motifs and forbidden elements

Assign each accent a semantic job such as problem, solution, evidence, or action. Keep those jobs consistent across the deck.

Read [references/style-extraction.md](references/style-extraction.md) for the extraction checklist and the two reference-style recipes proven in this workflow.

## Design content-aware slides

Vary the composition according to the content. Do not reuse a generic hero image on every slide.

- Make data slides lead with numbers and meaning.
- Make pain-point slides show categories and consequences.
- Make comparisons expose the difference at a glance.
- Make process slides show sequence or dependency.
- Make deliverable slides show what is produced and where it is used.
- Make case studies show before, intervention, evidence, and outcome.
- Make the final slide reduce action to a small number of inputs or decisions.

Keep a shared visual system while varying silhouettes, information density, and focal point.

## Preview before finalizing

Never ask the user to approve an entire deck from the cover alone.

1. Generate the cover to confirm the broad visual direction.
2. Immediately generate representative inner slides covering at least:
   - one data or evidence slide
   - one comparison or process slide
   - one service or deliverable slide
   - one case-study or CTA slide
3. For a deck already fully specified, render the complete deck as contact sheets in groups of four slides.
4. Ask for feedback on hierarchy, density, color, and illustration treatment rather than only “whether it looks good.”

Run `bash scripts/build_contact_sheets.sh <rendered-slide-dir> <output-dir>` to compose rendered slide PNGs into readable preview groups.

## Implement the deck

Follow the `Presentations` skill requirements:

- Use `@oai/artifact-tool` from a plain JavaScript ES module.
- Default to a 16:9, 1280×720 canvas unless the source specifies otherwise.
- Use editable text and shapes for titles, body copy, tables, and simple diagrams.
- Use generated or retrieved images for substantial illustrative visuals.
- Keep Chinese text exact and choose a CJK-capable font for rendering; expect Office to substitute if the exact font is unavailable on the user's device.
- Keep title slides minimal and body text comfortably readable.
- Avoid template watermarks, stock marks, copied logos, and unresolved placeholders.

For a new visual variant with unchanged content, compare the content ledger against both decks before delivery. Layout may change; text, numbers, sequence, and CTA meaning may not.

## Validate and deliver

Render and inspect every slide individually at full size. Then inspect the whole-deck contact sheets for rhythm and consistency.

Fix:

- overflow, clipping, and unintended overlap
- incorrect wrapping or undersized text
- low contrast on alternating backgrounds
- inconsistent accent meaning
- missing or changed content
- broken symbols caused by unavailable glyphs
- decorative images that obscure the message

Run `bash scripts/validate_pptx.sh <deck.pptx>` after export. Read [references/preview-and-qa.md](references/preview-and-qa.md) for the complete review order.

Deliver the editable PPTX and state any intentional placeholders, especially QR codes, contact details, logos, and missing client assets.
