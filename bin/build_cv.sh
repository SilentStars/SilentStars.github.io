#!/usr/bin/env bash
# Compile the general CV (cv/general/cv.tex) and publish it as the site's
# downloadable PDF (assets/pdf/cv.pdf). Requires a TeX distribution with latexmk.
set -euo pipefail

cd "$(dirname "$0")/.."
latexmk -pdf -interaction=nonstopmode -halt-on-error -cd cv/general/cv.tex
cp cv/general/cv.pdf assets/pdf/cv.pdf
echo "Updated assets/pdf/cv.pdf from cv/general/cv.tex"
