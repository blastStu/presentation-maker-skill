---
name: presentation-maker-skill
description: Creates a beautiful, self-contained HTML slide deck summarising a conversation. Use when asked to "make a presentation", "create slides", or "summarise this into a deck". Produces a single HTML file that opens in any browser and can be printed to PDF with Cmd+P. No external PDF tools required.
---

# HTML Presentation Skill

## When to use
When the user asks for a slide deck, presentation, or visual summary of a conversation or topic. This skill produces a polished, self-contained HTML file — no LaTeX, wkhtmltopdf, or other PDF tooling required.

If there is nothing to summarise, say so and stop.

## What to do
Look at the conversation that has just taken place between us. Your task is to summarize this conversation into a slide deck for future use.

If we discussed a topic in detail, or something needed clarification, that makes it an important point or even a section if we spent a lot of time on it, so make sure you include detail on it.

If I said something was important in the conversation, make sure it include it.

Create diagrams for easy reading of the slide if appropriate.

Don't make stuff up. If we didn't talk about it, don't add it.

## What to produce
A single `.html` file with all styles inline. The file must:

- Open correctly in any modern browser with no external dependencies (except optionally Mermaid CDN for diagrams)
- Use 1280×720px slide dimensions (16:9) with `margin: 2rem auto` between slides for screen viewing
- Include `@media print` CSS so each slide breaks to a new page when printed — tell the user to use **Cmd+P → Save as PDF** in landscape mode with margins set to None
- Be visually dark-themed and polished — see the design system below
- Use a balance of bullet points and free text, the deck should be concise but understandable. Include short prose on each slide, not just bullet points — slides should be readable later without context

## Slide structure

Always include:
1. **Title slide** — title, one-paragraph description of what the deck covers, date/author badges
2. **About This Deck** — overview of sections covered and why it matters
3. **Section divider slides** — one per major topic, large section number watermark
4. **Content slides** — one slide per key concept; use the layout helpers below
5. **Key Takeaways slide** — bullet list of the most important conclusions
6. **References slide** — documents reviewed, GitHub repos, external URLs

## Design system

Use this CSS variable palette and component set. Copy it faithfully — this is what makes the output look good.

### CSS variables
```css
:root {
  --primary: #2563eb;
  --secondary: #7c3aed;
  --accent: #f59e0b;
  --dark: #0f172a;
  --card: #1e293b;
  --text: #f8fafc;
  --muted: #94a3b8;
  --green: #10b981;
  --red: #dc2626;
  --border: #334155;
}
body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif; background: #0a0f1e; color: var(--text); }
```

### Slide shell
```html
<div class="slide">
  <div class="slide-header">
    <span>Section name · Topic</span>
    <span class="slide-number">N</span>
  </div>
  <div class="slide-body">
    <h2 class="slide-title">Slide Title</h2>
    <p class="subtitle">One sentence explaining the slide in plain English.</p>
    <!-- content here -->
  </div>
</div>
```

### Key CSS for slides
```css
.slide {
  width: 1280px; height: 720px; margin: 2rem auto;
  background: var(--dark); border: 1px solid var(--border);
  border-radius: 12px; overflow: hidden;
  display: flex; flex-direction: column;
  box-shadow: 0 20px 60px rgba(0,0,0,0.5);
}
.slide-header {
  background: linear-gradient(135deg, var(--primary), var(--secondary));
  padding: 0.6rem 2.5rem; font-size: 0.75rem; font-weight: 600;
  letter-spacing: 0.08em; text-transform: uppercase;
  display: flex; justify-content: space-between;
}
.slide-body { flex: 1; padding: 2.2rem 2.5rem 1.5rem; display: flex; flex-direction: column; overflow: hidden; }
h1.slide-title {
  font-size: 3rem; font-weight: 800;
  background: linear-gradient(135deg, var(--primary), var(--secondary), var(--accent));
  -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;
}
h2.slide-title { font-size: 2rem; font-weight: 700; color: var(--text); margin-bottom: 0.6rem; }
.subtitle { font-size: 1.15rem; color: var(--muted); margin-bottom: 1.2rem; line-height: 1.5; }
```

### Section divider slide
```html
<div class="slide divider">
  <div class="section-number">01</div>
  <h2>Section Title</h2>
  <p>One sentence describing what this section covers.</p>
</div>
```
```css
.slide.divider {
  background: linear-gradient(135deg, #0d1b3e 0%, #1a0533 100%);
  justify-content: center; align-items: center; text-align: center;
}
.slide.divider .section-number {
  font-size: 5rem; font-weight: 900; opacity: 0.08;
  position: absolute; top: 50%; left: 50%; transform: translate(-50%, -60%); font-family: monospace;
}
.slide.divider h2 {
  font-size: 2.8rem; font-weight: 800;
  background: linear-gradient(135deg, var(--primary), var(--secondary));
  -webkit-background-clip: text; -webkit-text-fill-color: transparent; background-clip: text;
  margin-bottom: 0.6rem; z-index: 1;
}
.slide.divider p { color: var(--muted); font-size: 1.1rem; max-width: 700px; z-index: 1; line-height: 1.6; }
```

### Layout helpers
```css
/* Two-column layout */
.cols { display: flex; gap: 1.5rem; flex: 1; }
.col  { flex: 1; }

/* Bullet point list */
ul.points { list-style: none; display: flex; flex-direction: column; gap: 0.5rem; }
ul.points li {
  padding: 0.55rem 0.8rem 0.55rem 1rem;
  background: var(--card); border-left: 3px solid var(--primary);
  border-radius: 0 6px 6px 0; font-size: 0.88rem; line-height: 1.4; color: var(--muted);
}
ul.points li strong { color: var(--text); }
ul.points li.green  { border-color: var(--green); }
ul.points li.red    { border-color: var(--red); }
ul.points li.amber  { border-color: var(--accent); }

/* Card */
.card {
  background: var(--card); border: 1px solid var(--border);
  border-radius: 8px; padding: 1rem 1.2rem; margin-bottom: 0.7rem;
}
.card h3 { font-size: 0.9rem; font-weight: 700; color: var(--primary); margin-bottom: 0.3rem; text-transform: uppercase; letter-spacing: 0.05em; }
.card p, .card li { font-size: 0.82rem; color: var(--muted); line-height: 1.5; }
.card ul { list-style: disc; padding-left: 1.1rem; }

/* Callout box */
.callout {
  background: linear-gradient(135deg, rgba(37,99,235,0.12), rgba(124,58,237,0.12));
  border: 2px solid var(--primary); border-radius: 8px; padding: 0.9rem 1.2rem; margin-bottom: 0.8rem;
}
.callout p { font-size: 0.85rem; color: var(--text); line-height: 1.55; }
.callout.green { border-color: var(--green); background: rgba(16,185,129,0.08); }
.callout.amber { border-color: var(--accent); background: rgba(245,158,11,0.08); }

/* Badge */
.badge {
  display: inline-block; padding: 0.2rem 0.6rem; border-radius: 4px;
  font-size: 0.72rem; font-weight: 700; letter-spacing: 0.04em; text-transform: uppercase;
}
.badge.green  { background: rgba(16,185,129,0.15); color: var(--green);  border: 1px solid var(--green); }
.badge.red    { background: rgba(220,38,38,0.15);  color: var(--red);    border: 1px solid var(--red); }
.badge.amber  { background: rgba(245,158,11,0.15); color: var(--accent); border: 1px solid var(--accent); }
.badge.blue   { background: rgba(37,99,235,0.15);  color: #60a5fa;       border: 1px solid #60a5fa; }

/* Table */
table { width: 100%; border-collapse: collapse; font-size: 0.82rem; margin-top: 0.5rem; }
th    { background: var(--primary); color: white; padding: 0.5rem 0.8rem; text-align: left; font-weight: 600; }
td    { padding: 0.45rem 0.8rem; color: var(--muted); border-bottom: 1px solid var(--border); }
tr:nth-child(even) td { background: rgba(255,255,255,0.03); }
td strong { color: var(--text); }
```

### Print CSS (required)
```css
@media print {
  body { background: white; }
  .slide {
    width: 100%; height: auto; min-height: 100vh;
    margin: 0; border-radius: 0; border: none; box-shadow: none;
    page-break-after: always; break-after: page;
  }
  /* Prevent a blank trailing page after the last slide */
  .slide:last-child {
    page-break-after: avoid;
    break-after: avoid;
  }
  /* Chrome's PDF engine does not correctly clip background-clip:text —
     the gradient bounding box renders as a visible rectangle. Use plain colors. */
  h1.slide-title {
    background: none;
    -webkit-text-fill-color: #93c5fd;
    color: #93c5fd;
  }
  .slide.divider h2 {
    background: none;
    -webkit-text-fill-color: #60a5fa;
    color: #60a5fa;
  }
}
```

### Mermaid diagrams (optional)
Include the Mermaid CDN script and initialise with the dark theme:
```html
<script src="https://cdn.jsdelivr.net/npm/mermaid/dist/mermaid.min.js"></script>
<script>
  mermaid.initialize({ startOnLoad: true, theme: 'dark', themeVariables: {
    background: '#1e293b', primaryColor: '#2563eb', primaryTextColor: '#f8fafc',
    lineColor: '#64748b', fontSize: '13px'
  }});
</script>
```
Wrap diagrams in a `.mermaid-wrap` div:
```css
.mermaid-wrap {
  background: var(--card); border: 1px solid var(--border);
  border-radius: 8px; padding: 0.8rem; flex: 1;
  display: flex; align-items: center; justify-content: center; overflow: hidden;
}
```

## Output instructions

1. Write the complete HTML to a single `.html` file. Choose a descriptive filename based on the topic.
2. Tell the user where the file is saved.
3. Tell the user to open it in Chrome or Safari, then **Cmd+P → Save as PDF**, landscape orientation, margins set to None.
4. Do not leave any temporary files behind.
5. Do not produce any other output format — only the `.html` file.
