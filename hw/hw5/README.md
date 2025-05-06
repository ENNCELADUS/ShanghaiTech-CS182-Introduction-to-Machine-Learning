# LaTeX Compilation Environment

This repository contains LaTeX files for homework assignments. Follow these instructions to set up a LaTeX compilation environment.

## Setup Instructions

### Install LaTeX (TeX Live)

#### For Ubuntu/Debian/Linux Mint:

```bash
make install-texlive
```

This will install:
- texlive-xetex (XeLaTeX compiler)
- texlive-latex-recommended (recommended packages)
- texlive-latex-extra (extra packages)
- texlive-science (scientific packages)

#### For macOS:

```bash
make install-texlive-mac
```

This will install MacTeX using Homebrew.

### Manual Installation

If the Makefile commands don't work, you can install manually:

#### Ubuntu/Debian/Linux Mint:
```bash
sudo apt-get update
sudo apt-get install texlive-xetex texlive-latex-recommended texlive-latex-extra texlive-science
```

#### macOS:
Install [MacTeX](https://www.tug.org/mactex/) or use Homebrew:
```bash
brew install --cask mactex
```

#### Windows:
Download and install [MiKTeX](https://miktex.org/download) or [TeX Live](https://www.tug.org/texlive/windows.html)

## Compiling LaTeX Documents

To compile all LaTeX documents:
```bash
make
```

This will generate PDF files from your LaTeX source files.

To clean auxiliary files:
```bash
make clean
```

## Project Structure

- `writing/` - Contains all LaTeX files
  - `hw5_writing.tex` - Main LaTeX document
  - `problems/` - Individual problem files included in the main document
  - `defs.tex` - Custom definitions

## Manual Compilation

If you prefer to compile manually:

```bash
cd writing
xelatex hw5_writing.tex
xelatex hw5_writing.tex  # Run twice for proper references
``` 