<div align="center">

# HKUST(GZ) Thesis Template

**English** | [中文](README.zh.md)

A modern LaTeX template for Master's and PhD theses at the Hong Kong University of Science and Technology (Guangzhou).

[![GitHub stars](https://img.shields.io/github/stars/crimson-and-clover/hkustgz-thesis-template?style=social)](https://github.com/crimson-and-clover/hkustgz-thesis-template/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow)](https://opensource.org/licenses/MIT)
[![GitHub release](https://img.shields.io/github/v/release/crimson-and-clover/hkustgz-thesis-template)](https://github.com/crimson-and-clover/hkustgz-thesis-template/releases)
[![Compile LaTeX](https://github.com/crimson-and-clover/hkustgz-thesis-template/actions/workflows/compile-latex.yml/badge.svg?branch=master)](https://github.com/crimson-and-clover/hkustgz-thesis-template/actions/workflows/compile-latex.yml)

[![Last Commit](https://img.shields.io/github/last-commit/crimson-and-clover/hkustgz-thesis-template)](https://github.com/crimson-and-clover/hkustgz-thesis-template/commits/master)
[![XeLaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080)](https://tug.org/xetex/)
[![Overleaf](https://img.shields.io/badge/Overleaf-Ready-47A141)](https://www.overleaf.com/)

</div>

## Features

- **Easy to Use**: Works with Overleaf, TeX Live, MiKTeX, and other modern LaTeX editors. Supports both English and Chinese text naturally.
- **Clean Structure**: Template files are organized into separate folders. Want to change fonts? Just edit one file. Need to adjust margins? Go to another. No need to dig through hundreds of lines of code.
- **Auto PDF Generation**: Push your changes to GitHub, and the PDF is built automatically. Download it from the Actions tab—no need to install LaTeX on every computer.
- **Thesis Layout**: Uses the HKUST(GZ) sample page order, with lowercase Roman page numbers from the title page and Arabic numbering from Chapter 1.
- **Modern Citations**: Uses the industry-standard IEEE citation style. Supports DOI links and arXiv preprints.

## Project Structure

```
.
├── main.tex                    # Main thesis file (user editing)
├── references.bib              # Bibliography database
├── .latexmkrc                  # latexmk configuration (XeLaTeX + Biber)
├── chapters/                   # Chapter content
│   ├── 01_acknowledgments.tex
│   ├── 02_abstract.tex
│   ├── 03_introduction.tex
│   ├── 04_literature_review.tex
│   ├── 05_methods.tex
│   ├── 06_experiments.tex
│   ├── 07_conclusion.tex
│   └── 08_supplementary.tex
├── figures/                    # Images and figures
├── template/                   # Template files (do not modify)
│   ├── hkustgz-thesis.cls     # Main document class
│   ├── fonts/                 # Optional local Windows fonts (see below)
│   ├── config/                # Modular configurations
│   │   ├── 01-fonts.tex
│   │   ├── 02-layout.tex
│   │   ├── 03-headings.tex
│   │   ├── 04-floats.tex
│   │   ├── 05-math.tex
│   │   ├── 06-references.tex
│   │   └── 07-hyperlinks.tex
│   └── pages/                 # Page definitions
│       ├── titlepage.tex
│       ├── authorization.tex
│       ├── signature.tex
│       └── abstractpage.tex
└── .github/workflows/          # CI/CD configuration
    └── compile-latex.yml
```

## Quick Start

### Prerequisites

- [TeX Live](https://tug.org/texlive/) (2023 or later) or [MiKTeX](https://miktex.org/)
- XeLaTeX compiler
- Biber bibliography processor

### Overleaf Setup

If using [Overleaf](https://www.overleaf.com/):

1. Upload all files to a new project
2. Click **Menu** (top left)
3. Change **Compiler** from "pdfLaTeX" to **"XeLaTeX"**
4. Recompile the project

### Local Compilation

```bash
# Recommended: compile with latexmk (uses .latexmkrc automatically)
latexmk main.tex

# Or run XeLaTeX + Biber manually
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

In VS Code, choose **LaTeX Workshop: Build with recipe → latexmk (latexmkrc)** to use the project's XeLaTeX and Biber settings. The default recipe passes `-pdf`, which selects pdfLaTeX.

### Configuration

Edit the following in `main.tex`:

```latex
\title{Your Thesis Title}
% \titlecn{你的中文论文标题}  % Optional, for the Chinese abstract
\author{Your Name}
% Degree setting: \degree[abbreviation]{full name}
% Using predefined macros: \degree[\PhDabbr]{\PhD}  or \degree[\MPhilabbr]{\MPhil}  or \degree[\MScabbr]{\MSc}
% Direct string: \degree[PhD]{Doctor of Philosophy}
% Full name only (abbr=full): \degree{Doctor of Philosophy}
\degree[\PhDabbr]{\PhD}
\department{Your Department}
\subject{Your Subject}
\advisor{Prof. XXX}
\cosupervisor{Prof. YYY}     % Co-supervisor (optional)
\depthead{Prof. ZZZ}{Thrust Name}  % Format: \depthead{Name}{Thrust}
\titlepagedate{March 2026}   % Title page: Month Year format
\authdate{25 March 2026}     % Authorization/Signature page: DD Month YYYY format
```

## Customization

### Code highlighting with minted

From v2.0.0, enable the optional `minted` package by adding the class option in `main.tex`.

```latex
\documentclass[a4paper,minted]{template/hkustgz-thesis}
```

Install `minted` and its highlighting dependencies for your TeX distribution, then build trusted documents with `latexmk -shell-escape main.tex`. Existing papers using the `minted` environment need this option unless they already load the package themselves.

### Fonts

Edit `template/config/01-fonts.tex` to customize fonts. The template automatically detects available CJK fonts in this priority:
1. Source Han Serif/Sans SC
2. Noto Serif/Sans CJK SC (Linux / CI)
3. SimSun/SimHei (Windows)
4. PingFang SC / Heiti TC (macOS)
5. AR PL UMing (fallback)

> ℹ️ **Note on Optional Windows Fonts in `template/fonts/`**
>
> By default, `template/fonts/` is empty because Microsoft fonts (Times New Roman, Arial, Courier New) are proprietary and cannot be redistributed in an open-source repository.
>
> - **Automatic Fallback**: Without files in `template/fonts/`, the template automatically uses system-installed Microsoft fonts (Windows/macOS) or falls back to open-source TeX Gyre equivalents (Linux / GitHub Actions / Overleaf) — no configuration changes required.
> - **Optional Local Fonts**: If you want exact Times New Roman / Arial / Courier New rendering in Linux or private CI/CD, copy the 12 `.ttf` files (`times*.ttf`, `arial*.ttf`, `cour*.ttf`) from `C:\Windows\Fonts\` into `template/fonts/`:
>
> ```powershell
> # Run in PowerShell from project root (do NOT commit these to public repos)
> Copy-Item "C:\Windows\Fonts\times*.ttf" template/fonts/
> Copy-Item "C:\Windows\Fonts\arial*.ttf" template/fonts/
> Copy-Item "C:\Windows\Fonts\cour*.ttf" template/fonts/
> ```

### Bibliography Style

Edit `template/config/06-references.tex`:

```latex
\RequirePackage[
  backend=biber,
  style=ieee,        % Change to: numeric, authoryear, apa, etc.
  ...
]{biblatex}
```

### Page Layout

Edit `template/config/02-layout.tex` to adjust margins and spacing:

```latex
\geometry{
  a4paper,
  margin=25mm,       % Adjust margins here
  ...
}
```

## GitHub Actions

GitHub Actions builds the thesis on pushes to `master` and `dev-*` and on pull requests targeting `master`. Download `main.pdf` from the `thesis-pdf` artifact in the Actions tab.

Pushing a new version tag publishes `main.pdf` to GitHub Releases. Replace `vX.Y.Z` with the new version.

```bash
git tag -a vX.Y.Z -m "Release vX.Y.Z"
git push origin vX.Y.Z
```

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests.

When contributing:
- Ensure your changes follow the existing code style
- Test the template compiles successfully with XeLaTeX
- Update documentation if you add new features

## Acknowledgments

This template was developed for HKUST(GZ) students and researchers. We thank the LaTeX community for their excellent packages and documentation.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

This is an unofficial template. Check the [HKUST(GZ) thesis preparation guidelines and sample pages](https://fytgs.hkust-gz.edu.cn/rpg-handbook/guidelines-on-thesis-preparation) before submitting your thesis.
