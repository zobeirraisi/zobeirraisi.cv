#!/bin/sh
# Rebuild cv.pdf from cv.html (needs google-chrome and the Noto Sans font).
# Built from file://, so the email script in cv.html is skipped and the PDF keeps the "[at]" form.
cd "$(dirname "$0")" && google-chrome --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf=cv.pdf "file://$PWD/cv.html" 2>/dev/null && pdfinfo cv.pdf | grep Pages
