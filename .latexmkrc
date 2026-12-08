# ============================================================
# HKUST(GZ) Thesis - latexmk Configuration
# Default compiler: XeLaTeX + Biber
# ============================================================

$pdf_mode = 5;
$xelatex = 'xelatex -file-line-error -halt-on-error -interaction=nonstopmode -synctex=1 %O %S';
$biber = 'biber %O %S';
$bibtex_use = 2;
$clean_ext = 'synctex.gz bbl bcf run.xml';
