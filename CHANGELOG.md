# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [2.0.0] - 2026-12-08

### Added
- Degree abbreviation/full name support: `\degree[abbr]{full}` command
- Added abbreviation macros: `\MPhilabbr`, `\PhDabbr`, `\MScabbr`
- Added `\titlecn{...}` command for Chinese abstract title
- Added optional `minted` class option (`\documentclass[a4paper,minted]{template/hkustgz-thesis}`)
- Added `.latexmkrc` for `latexmk` XeLaTeX + Biber builds
- GitHub Issue templates for bug reports and feature requests
- Pull Request template
- This CHANGELOG file
- CITATION.cff for academic citations
- CONTRIBUTING.md for contribution guidelines

### Changed
- Updated signature page to use `\@degreeabbr` instead of hard-coded "MPhil"
- **Breaking (minted users)**: `minted` is no longer auto-loaded by default so standard `xelatex` builds without `-shell-escape` succeed; existing theses using `minted` should pass the `minted` class option (e.g. `\documentclass[a4paper,minted]{template/hkustgz-thesis}`) or load `\usepackage{minted}` in `main.tex`
- Updated GitHub Actions workflow to run on `pull_request` and use least-privilege permissions with a separate `release` job

### Fixed
- Improved degree handling across title page and signature page
- Fixed title page numbering (prints `i` per official sample pages, advances page counter to `ii` for Abstract), added `Table of Contents` entry to TOC, and fixed PDF bookmark anchors (`\phantomsection`)
- Fixed missing `xspace` package for `\etal`/`\eg`/`\ie` macros
- Fixed `ulem` turning `\emph{}` into underlines by passing `[normalem]`
- Removed conflicting `titletoc` package (unified on `tocloft`)
- Fixed stray header rule when header is empty and restored `\pagestyle{fancy}` in `\mainmatter`
- Removed manual `\citep`/`\citet` overrides to preserve full `biblatex` `natbib=true` support
- Updated README badges and documentation inconsistencies

## [1.0.0] - 2026-02-18

### Added
- Initial release of HKUST(GZ) Thesis Template
- Modular configuration system with 7 config files
- Support for MPhil, PhD, and MSc degrees
- Automatic font detection and fallback
- XeLaTeX + biblatex + biber toolchain
- GitHub Actions CI/CD for automatic PDF generation
- Bilingual support (English/Chinese)
- IEEE citation style
- Professional thesis formatting following HKUST(GZ) guidelines
- Title page, authorization page, signature page, abstract page
- MIT License

[Unreleased]: https://github.com/crimson-and-clover/hkustgz-thesis-template/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/crimson-and-clover/hkustgz-thesis-template/compare/v1.0.0...v2.0.0
[1.0.0]: https://github.com/crimson-and-clover/hkustgz-thesis-template/releases/tag/v1.0.0