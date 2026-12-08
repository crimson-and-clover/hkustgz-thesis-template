<div align="center">

# HKUST(GZ) 学位论文模板

[English](README.md) | **中文**

香港科技大学（广州）硕士和博士学位论文的现代化 LaTeX 模板。

[![GitHub stars](https://img.shields.io/github/stars/crimson-and-clover/hkustgz-thesis-template?style=social)](https://github.com/crimson-and-clover/hkustgz-thesis-template/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow)](https://opensource.org/licenses/MIT)
[![GitHub release](https://img.shields.io/github/v/release/crimson-and-clover/hkustgz-thesis-template)](https://github.com/crimson-and-clover/hkustgz-thesis-template/releases)
[![Compile LaTeX](https://github.com/crimson-and-clover/hkustgz-thesis-template/actions/workflows/compile-latex.yml/badge.svg?branch=master)](https://github.com/crimson-and-clover/hkustgz-thesis-template/actions/workflows/compile-latex.yml)

[![Last Commit](https://img.shields.io/github/last-commit/crimson-and-clover/hkustgz-thesis-template)](https://github.com/crimson-and-clover/hkustgz-thesis-template/commits/master)
[![XeLaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080)](https://tug.org/xetex/)
[![Overleaf](https://img.shields.io/badge/Overleaf-Ready-47A141)](https://www.overleaf.com/)

</div>

## 特性

- **易于使用**：兼容 Overleaf、TeX Live、MiKTeX 等现代 LaTeX 编辑器。天然支持中英文混排。
- **结构清晰**：模板文件按功能分目录组织。需要改字体？编辑一个文件即可。调整页边距？去另一个文件。无需在数百行代码中翻找。
- **自动 PDF 生成**：推送到 GitHub 后自动编译生成 PDF。从 Actions 标签页下载即可——无需在每台电脑上安装 LaTeX。
- **论文版式**：按 HKUST(GZ) 样张排列页面，封面起用小写罗马数字编号，正文第一章起用阿拉伯数字编号。
- **现代引用**：使用行业标准的 IEEE 引用格式。支持 DOI 链接和 arXiv 预印本。

## 项目结构

```
.
├── main.tex                    # 主论文文件（用户编辑）
├── references.bib              # 参考文献数据库
├── .latexmkrc                  # latexmk 配置（默认 XeLaTeX + Biber）
├── chapters/                   # 章节内容
│   ├── 01_acknowledgments.tex
│   ├── 02_abstract.tex
│   ├── 03_introduction.tex
│   ├── 04_literature_review.tex
│   ├── 05_methods.tex
│   ├── 06_experiments.tex
│   ├── 07_conclusion.tex
│   └── 08_supplementary.tex
├── figures/                    # 图片和图表
├── template/                   # 模板文件（请勿修改）
│   ├── hkustgz-thesis.cls     # 主文档类
│   ├── fonts/                 # 可选本地 Windows 字体（见下方说明）
│   ├── config/                # 模块化配置
│   │   ├── 01-fonts.tex
│   │   ├── 02-layout.tex
│   │   ├── 03-headings.tex
│   │   ├── 04-floats.tex
│   │   ├── 05-math.tex
│   │   ├── 06-references.tex
│   │   └── 07-hyperlinks.tex
│   └── pages/                 # 页面定义
│       ├── titlepage.tex
│       ├── authorization.tex
│       ├── signature.tex
│       └── abstractpage.tex
└── .github/workflows/          # CI/CD 配置
    └── compile-latex.yml
```

## 快速开始

### 环境要求

- [TeX Live](https://tug.org/texlive/)（2023 或更新版本）或 [MiKTeX](https://miktex.org/)
- XeLaTeX 编译器
- Biber 文献处理工具

### Overleaf 设置

如果使用 [Overleaf](https://www.overleaf.com/)：

1. 上传所有文件到新项目
2. 点击左上角 **菜单**
3. 将 **编译器** 从 "pdfLaTeX" 改为 **"XeLaTeX"**
4. 重新编译项目

### 本地编译

```bash
# 推荐：使用 latexmk 自动编译（读取根目录 .latexmkrc）
latexmk main.tex

# 或手动运行 XeLaTeX + Biber
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

在 VS Code 中选择 **LaTeX Workshop: Build with recipe → latexmk (latexmkrc)**，使用项目配置的 XeLaTeX 和 Biber。插件的默认配方会传入 `-pdf`，从而调用 pdfLaTeX。

### 配置

在 `main.tex` 中编辑以下信息：

```latex
\title{你的论文标题}
% \titlecn{你的中文论文标题}  % 可选，用于中文摘要
\author{你的姓名}
% 学位设置：\degree[简称]{全称}
% 使用预定义宏：\degree[\MPhilabbr]{\MPhil}  或 \degree[\PhDabbr]{\PhD}  或 \degree[\MScabbr]{\MSc}
% 直接写字符串：\degree[MPhil]{Master of Philosophy}
% 只写全称（简称=全称）：\degree{Master of Philosophy}
\degree[\MPhilabbr]{\MPhil}
\department{你的学院}
\subject{你的专业}
\advisor{XXX 教授}
\cosupervisor{YYY 教授}      % 合作导师（可选）
\depthead{ZZZ 教授}{Thrust 名称}   % 格式：\depthead{姓名}{Thrust}
\titlepagedate{March 2026}   % 封面使用英文月、年
\authdate{25 March 2026}     % 授权页和签名页使用日、英文月、年
```

## 自定义

### 使用 minted 高亮代码

从 v2.0.0 起，如需使用 `minted`，请在 `main.tex` 的文档类选项中启用。

```latex
\documentclass[a4paper,minted]{template/hkustgz-thesis}
```

按照所用 TeX 发行版的说明安装 `minted` 和高亮依赖，然后对可信文档运行 `latexmk -shell-escape main.tex`。已有论文如果使用了 `minted` 环境，且导言区没有自行加载该宏包，升级后需要添加这个选项。

### 字体

编辑 `template/config/01-fonts.tex` 自定义字体。模板按以下优先级自动检测可用的中文字体：
1. Source Han Serif/Sans SC（思源宋体/黑体）
2. Noto Serif/Sans CJK SC（Linux / CI）
3. SimSun/SimHei（宋体/黑体，Windows）
4. PingFang SC / Heiti TC（苹方/黑体，macOS）
5. AR PL UMing（文鼎UMing，备用）

> ℹ️ **关于 `template/fonts/` 中的可选 Windows 字体**
>
> 由于微软字体（Times New Roman、Arial、Courier New）受版权保护，默认开源仓库中 `template/fonts/` 目录为空。
>
> - **自动回退**：无需放入任何字体文件，模板会自动使用系统已安装的微软字体（Windows/macOS），或在 Linux / GitHub Actions / Overleaf 环境下自动回退到开源替代字体（TeX Gyre 系列）。
> - **可选本地字体**：如希望在 Linux 或私有 CI/CD 环境中严格使用 Windows 微软字体，可从 Windows 系统复制 12 个 `.ttf` 文件（`times*.ttf`、`arial*.ttf`、`cour*.ttf`）到 `template/fonts/`：
>
> ```powershell
> # 在项目根目录下运行 PowerShell（切勿将版权字体提交到公开仓库）
> Copy-Item "C:\Windows\Fonts\times*.ttf" template/fonts/
> Copy-Item "C:\Windows\Fonts\arial*.ttf" template/fonts/
> Copy-Item "C:\Windows\Fonts\cour*.ttf" template/fonts/
> ```

### 参考文献样式

编辑 `template/config/06-references.tex`：

```latex
\RequirePackage[
  backend=biber,
  style=ieee,        % 可改为：numeric、authoryear、apa 等
  ...
]{biblatex}
```

### 页面布局

编辑 `template/config/02-layout.tex` 调整页边距和行距：

```latex
\geometry{
  a4paper,
  margin=25mm,       % 在此调整页边距
  ...
}
```

## GitHub Actions

推送到 `master` 或 `dev-*` 分支，或向 `master` 发起 Pull Request 时，GitHub Actions 会构建论文。可在 Actions 的 `thesis-pdf` 构建产物中下载 `main.pdf`。

推送新版本标签会在 GitHub Releases 发布 `main.pdf`。将 `vX.Y.Z` 替换为新版本号。

```bash
git tag -a vX.Y.Z -m "Release vX.Y.Z"
git push origin vX.Y.Z
```

## 贡献

欢迎贡献！请随时提交 Issue 或 Pull Request。

参与贡献时：
- 确保你的更改遵循现有的代码风格
- 使用 XeLaTeX 测试模板能成功编译
- 如果添加新功能，请更新文档

## 致谢

本模板为 HKUST(GZ) 学生和研究人员开发。感谢 LaTeX 社区提供的优秀软件包和文档。

## 许可证

本项目采用 MIT 许可证——详见 [LICENSE](LICENSE) 文件。

---

这是非官方模板。提交论文前，请查阅 [HKUST(GZ) 论文撰写指南及样张](https://fytgs.hkust-gz.edu.cn/rpg-handbook/guidelines-on-thesis-preparation)。
