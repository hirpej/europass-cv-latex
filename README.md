<div align="center">

# Europass CV — LaTeX Template

**A pixel-faithful replica of the official Europass CV, written in LaTeX.**
Fill in a simple form, click *Recompile*, get a professional Europass-style PDF.
No LaTeX knowledge needed.

[![Open in Overleaf](https://img.shields.io/badge/Open%20in-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/docs?snip_uri=https://github.com/hirpej/europass-cv-latex/archive/refs/heads/main.zip&engine=xelatex)
![Engine](https://img.shields.io/badge/engine-XeLaTeX-blue)
![License](https://img.shields.io/badge/license-MIT-green)

<img src="docs/preview-page-1.png" width="32%"> <img src="docs/preview-page-2.png" width="32%"> <img src="docs/preview-page-3.png" width="32%">

*Example CV of a fictional Senior Software Engineer — [download the PDF](docs/example-cv.pdf)*

</div>

---

## Table of contents

- [What is a Europass CV?](#what-is-a-europass-cv)
- [Why this template?](#why-this-template)
- [Quick start (Overleaf — recommended)](#quick-start-overleaf--recommended)
- [Quick start (local)](#quick-start-local)
- [How to fill it in](#how-to-fill-it-in)
- [Section reference](#section-reference)
- [Tips & rules](#tips--rules)
- [Project structure](#project-structure)
- [The Europass logo](#the-europass-logo)
- [FAQ / troubleshooting](#faq--troubleshooting)
- [Credits & license](#credits--license)

---

## What is a Europass CV?

**Europass** is a free set of online tools run by the **European Commission** to help people
present their skills, qualifications and experience in a way that is understood across Europe.
Its best-known tool is the **Europass CV**:

- 🇪🇺 **A common European format.** It is one of the best-known CV formats in Europe and is
  familiar to employers, universities and training providers in the EU, the EEA and
  candidate countries.
- 🌍 **Multilingual.** The official editor works in around 30 European languages.
- 💼 **Used for real applications.** People use it to apply for **jobs**, **university
  admissions** (Bachelor / Master / PhD), **scholarships** and **exchange programmes such as
  Erasmus+**, **internships** and **volunteering**. Some public-sector employers and
  institutions in Europe ask for it explicitly.
- 🧩 **Structured and comparable.** Every CV has the same sections (education, work, skills,
  languages, certificates …), so recruiters can compare candidates quickly.
  Language skills use the **CEFR** scale (A1 – C2), and education uses **EQF levels**, both
  of which are understood everywhere in Europe.
- 🆓 **Free.** The official service is free of charge. It is connected to **EURES**, the
  European job-mobility portal.

> Official site: <https://europass.europa.eu>

### So why not just use the official website?

The online editor is great, but it has limits:

| Official Europass editor | This LaTeX template |
|---|---|
| Layout is fixed; small tweaks are impossible | You control everything; the design stays identical |
| Data lives in an online account | Your CV is a plain text file you own — easy to version with Git |
| Copy/pasting between versions is tedious | Duplicate a block, edit, recompile |
| Hard to keep several tailored versions | One file per application, or one Git branch per job |

---

## Why this template?

- 🎯 **Looks like the real thing** — fonts (Open Sans), colours, icons, spacing and the
  blue frame were measured from an official Europass PDF.
- 📝 **Form-style input** — every entry is a list of `field = {value}` pairs. You never touch
  layout code.
- 🙈 **Empty = invisible** — leave any field empty and it simply does not appear. No stray
  separators, no blank lines.
- 📐 **Automatic spacing** — add or remove as many entries as you like; spacing is
  calculated for you.
- 🔢 **Smart fields**
  - `to = {1}` → prints **"Current"**
  - `employment type = {1|2}` → **(Full-time)** / **(Part-time)**
  - `work location = {2}` → **Remote**
  - `mode of learning = {1…7}` → the official Europass values
  - Links are shown as clean labels such as **"Link to the Certificate"**; `https://` is
    added automatically if you forget it.
- ⏎ **Press Enter for a new bullet** — in `duties = { … }` each line becomes a bullet point.
- 💬 **Every field is documented** right inside `main.tex`, with an **empty ready-to-fill
  block** in every section.
- ✍️ `\hr{...}` writes text in **red** — handy to mark what you still need to check.

---

## Quick start (Overleaf — recommended)

[Overleaf](https://www.overleaf.com) is a free online LaTeX editor — nothing to install.

**Option A — one click**

1. Click the **Open in Overleaf** button at the top of this page.
2. Log in to Overleaf; a new project is created with all files.
3. Check that **Menu → Settings → Compiler** is **XeLaTeX**.
4. Open `main.tex`, replace the example data with yours, and press **Recompile**.

**Option B — upload the ZIP**

1. On this page click **Code → Download ZIP**.
2. In Overleaf: **New Project → Upload Project** → choose the ZIP.
3. **Menu → Settings → Compiler → XeLaTeX**.
4. Edit `main.tex` → **Recompile** → **Download PDF**.

> ⚠️ The template **must** be compiled with **XeLaTeX** (it uses the bundled `.ttf` fonts).
> pdfLaTeX will fail.

## Quick start (local)

Requirements: a TeX distribution with XeLaTeX (TeX Live, MiKTeX or MacTeX).

```bash
git clone https://github.com/hirpej/europass-cv-latex.git
cd europass-cv-latex
xelatex main.tex
xelatex main.tex   # second run fixes the "page X / Y" numbers
```

The result is `main.pdf`.

---

## How to fill it in

Everything you edit is in **`main.tex`**. Each section looks like this:

```latex
\cvsection{WORK EXPERIENCE}

\work{
  company         = {Lumen Cloud Systems},
  website         = {https://www.example.com},
  job title       = {Senior Software Engineer},
  employment type = {1},          % 1 = Full-time | 2 = Part-time
  work location   = {1},          % 1 = On-site   | 2 = Remote
  city            = {Istanbul},
  country         = {Türkiye},
  from            = {03/2021},    % MM/YYYY
  to              = {1},          % 1 -> "Current"
  duties          = {
    Lead a team of 6 engineers building the event-streaming platform
    Redesigned the order pipeline on Kafka and Go, cutting p99 latency by 85\%
  },
  areas           = {Distributed Systems, Cloud Infrastructure},
}
```

…which renders as:

> 🏢 ***Lumen Cloud Systems*** – Istanbul, Türkiye
> **Senior Software Engineer (Full-time)**
> [ 03/2021 – Current ]
> • Lead a team of 6 engineers building the event-streaming platform
> • Redesigned the order pipeline on Kafka and Go, cutting p99 latency by 85%
> **Areas:** Distributed Systems, Cloud Infrastructure

**Three rules cover 95 % of the work:**

1. Write your information **between the `{ }`** after each `=`.
2. **Leave `{ }` empty** for anything you don't have → it is hidden in the PDF.
3. **To add an entry**, fill the *EMPTY* block of that section, or copy a whole block
   (from `\work{` to its closing `}`) and paste it below. Newest entries first.

---

## Section reference

### Header

```latex
\name{Abbas Bouazar}
\phone{(+90) 555 000 0000}
\email{abbas.bouazar@example.com}
\linkedin{Abbas Bouazar}{https://www.linkedin.com/in/...}   % {text shown}{link}
\github{abbas-bouazar}{https://github.com/...}
\website{abbasbouazar.dev}{https://www.example.com}
\home{Istanbul (Türkiye)}
\headerrow{Nationality}{Turkish}     % any extra row you like
\photo{photo.jpg}
```

Put `%` in front of a line to hide it. Rows appear in the order you write them.

### About me

```latex
\aboutme{One paragraph about you.}
```

### Education and training — `\education{…}`

| Field | Meaning |
|---|---|
| `degree`, `university` | Title line and institution |
| `from`, `to` | `MM/YYYY`; `to = {1}` → *Current* |
| `city`, `country` | Location |
| `website` | **Not printed** – makes the university name clickable |
| `field of study`, `level in EQF`, `type of credits`, `number of credits`, `final grade` | Info line, joined with `\|` automatically |
| `thesis or project` | `Thesis` or `Project` |
| `title of thesis or project` | Shown as *Thesis: …* / *Project: …* |
| `description of thesis or project` | Extra line below |
| `main subjects` | *Main subjects: …* line |
| `extra[Label] = {text}` | Any extra line *Label: text* (repeatable) |

### Work experience — `\work{…}`

| Field | Meaning |
|---|---|
| `company`, `website` | Employer (website makes it clickable) |
| `job title` | Bold line |
| `employment type` | `1` Full-time · `2` Part-time · empty = nothing |
| `work location` | `1` On-site (uses city/country) · `2` Remote |
| `city`, `country`, `from`, `to` | Location and dates |
| `duties = { … }` | **One bullet per line** |
| `areas` | Plain line *Areas: …* after the bullets |
| `extra[Label]` | Extra bullet *Label: text* |

### Skills — `\skillgroup{…}`

```latex
\skillgroup{
  title  = {Backend \& Cloud},
  skills = {Kubernetes, Docker, AWS, Kafka},   % commas -> " / " in the PDF
}
```

### Language skills

```latex
\mothertongue{Persian}
\lang{
  language           = {English},
  listening          = {C1},
  reading            = {C1},
  writing            = {C1},
  spoken production  = {C1},
  spoken interaction = {C1},
}
\languagelevels      % the grey CEFR legend – keep it last
```

### Projects · Publications · Certifications · Honours · Recommendations · Volunteering

| Command | Main fields | Link field → label in PDF |
|---|---|---|
| `\project{}` | `title`, `from`, `to`, `description` | `link to project` → *Link to the Project* |
| `\publication{}` | `title`, `date`, `authors`, `journal` | `link to publication` → *Link to the Publication* |
| `\certification{}` | `title`, `issuer`, `date`, `description`, `mode of learning`, `valid until`, `credential id` | `link to certificate` → *Link to the Certificate* |
| `\honour{}` | `title of honor`, `awarding institution`, `date`, `description` | `link to award page` → *Link to the Award* |
| `\recommendation{}` | `name of recommender`, `position`, `recommendation text`, `email`, `phone` | `link to recommendation` → *Link to the Recommendation* |
| `\volunteer{}` | `role`, `organisation`, `from`, `to`, `description` | `link to institute` → *Link to the Institute* |

`mode of learning`: `1` Work based · `2` Project based · `3` Presential · `4` Online ·
`5` Hybrid · `6` Blended · `7` Research-Lab based (or write your own text).

All of them also accept `extra[Label] = {text}`. In `description` and
`recommendation text`, pressing **Enter** starts a new line.

### A brand-new section

```latex
\cvsection{CONFERENCES}
\entry{[ 05/2025 ] Istanbul}{Conference name}{What you did there}
```

---

## Tips & rules

- **Special characters** must be escaped: `\&` `\%` `\_` `\#` `\$`.
- **Keep the comma** at the end of every `field = {value},` line.
- Inside `extra[ ... ]` use **plain text only** (no commas, no commands).
- **Dates:** use `MM/YYYY`. `to = {1}` prints *Current*.
- **Links:** write the full address (`https://…`). It becomes a clickable label.
- **Photo:** replace `photo.jpg` with your own (square images look best). Keep the same name
  or change `\photo{...}`.
- **Remove a section:** delete its `\cvsection{...}` line and everything below it up to the
  next `% =====` line.
- **Red text:** wrap anything you still need to verify in `\hr{...}`.

---

## Project structure

```
.
├── main.tex            ← the only file you edit
├── europasscv.cls      ← all design: layout, fonts, colours, spacing (don't edit)
├── photo.jpg           ← your photo (example: illustrated avatar)
├── OpenSans-*.ttf      ← text font
├── fa-*.ttf            ← Font Awesome icons (phone, mail, LinkedIn …)
└── docs/               ← preview images and the example PDF
```

---

## The Europass logo

The official Europass CV shows the EU flag + *europass* logo in the top-right corner.
That logo belongs to the European Union, so **it is not included in this repository**.
The template works without it.

If you want it for your own CV, take it from your own Europass-generated CV, save it
as **`europass-logo.png`** next to `main.tex`, and recompile. The class detects the file and
places it at the official position. Delete the file to remove the logo again.

> This project is **not affiliated with or endorsed by** the European Union, the European
> Commission or Europass. It is an independent, open-source layout inspired by the public
> Europass CV format.

---

## FAQ / troubleshooting

<details>
<summary><b>"Font OpenSans cannot be found" / fontspec error</b></summary>

You are not using XeLaTeX. In Overleaf go to **Menu → Settings → Compiler → XeLaTeX**.
Locally run `xelatex`, not `pdflatex`. All `.ttf` files must sit next to `main.tex`.
</details>

<details>
<summary><b>Page numbers show "1 / ??"</b></summary>

Compile twice (Overleaf does this automatically).
</details>

<details>
<summary><b>Error: Unknown field "..."</b></summary>

A field name is misspelled (e.g. `job tittle`). Compare with the empty block of that section.
</details>

<details>
<summary><b>Something disappeared / the PDF stops compiling after my edit</b></summary>

Check that every `{` has its `}` and every field line ends with a comma.
A `%` inside your text starts a comment; write `\%` instead.
</details>

<details>
<summary><b>Can I write my CV in another language?</b></summary>

Yes. Your content can be in any language supported by Open Sans (Latin, Greek, Cyrillic…).
Section headings are plain text in `main.tex` (`\cvsection{...}`), so you can translate them.
</details>

---

## Credits & license

- Template code (`europasscv.cls`, `main.tex`): **MIT License** — see [`LICENSE`](LICENSE).
- **Open Sans** — © The Open Sans Project Authors, SIL Open Font License 1.1.
- **Font Awesome Free 5** icons — © Fonticons, Inc., font files under SIL Open Font License 1.1.
- The example person *Abbas Bouazar*, his employers, schools and links are **fictional**.
- *Europass* is a trademark of the European Union; see [the logo note](#the-europass-logo).

If this template helped you, consider giving the repository a ⭐!
