# LaTeX Resumes — Makefile
#
# If pdflatex is not on your PATH, set it:
#   export PATH="/usr/local/texlive/2025basic/bin/universal-darwin:$$PATH"
# or override the variable:
#   make PDFLATEX=/path/to/pdflatex all

PDFLATEX ?= pdflatex

.PHONY: engineer-clean cover-letter all clean

engineer-clean:
	cd templates/engineer-clean && $(PDFLATEX) resume.tex && $(PDFLATEX) resume.tex

cover-letter:
	cd templates/cover-letter && $(PDFLATEX) coverletter-template.tex

all: engineer-clean cover-letter

clean:
	find templates -name '*.aux' -o -name '*.log' -o -name '*.out' | xargs rm -f
