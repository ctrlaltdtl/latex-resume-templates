# LaTeX Resume Templates

Two LaTeX templates for building clean, ATS-friendly resumes and cover letters.

## Templates

### [`engineer-clean`](templates/engineer-clean/)

ATS-optimized resume using Helvetica and a modular section structure. Content is split across individual files in `src/` — one per section — making it easy to maintain and swap content for different roles.

Based on [Audric Serador's SWE Resume Template](https://www.overleaf.com/latex/templates/swe-resume-template/bznbzdprjfyy) (CC BY 4.0).

**Sections:** heading, summary, skills, experience, projects, education, certifications, languages, publications

```bash
cd templates/engineer-clean
pdflatex resume.tex
```

### [`cover-letter`](templates/cover-letter/)

A cover letter template that matches the `engineer-clean` heading exactly for a consistent look across your application. Paragraph comments guide what to put in each section.

```bash
cd templates/cover-letter
pdflatex coverletter-template.tex
```

## Getting Started

1. Clone the repo:

   ```bash
   git clone https://github.com/ctrlaltdtl/latex-resume-templates.git
   cd latex-resume-templates
   ```

2. Edit the section files with your own content:

   - **Resume:** update files in `templates/engineer-clean/src/`
   - **Cover letter:** edit `templates/cover-letter/coverletter-template.tex`

3. Compile:

   ```bash
   make engineer-clean   # builds resume.pdf
   make cover-letter     # builds coverletter-template.pdf
   make all              # builds both
   make clean            # removes .aux, .log, .out artifacts
   ```

## Installation

**macOS** (using [Homebrew](https://brew.sh)):

```bash
brew install --cask mactex       # Full install (~4GB)
# OR minimal:
brew install --cask basictex
sudo tlmgr update --self
sudo tlmgr install enumitem fancyhdr titlesec preprint helvetic
```

**Ubuntu / Debian:**

```bash
sudo apt install texlive texlive-fonts-extra texlive-latex-extra
```

**Fedora / RHEL:**

```bash
sudo dnf install texlive texlive-enumitem texlive-fancyhdr texlive-titlesec texlive-helvetic
```

## License

[GPL-3.0](LICENSE)
