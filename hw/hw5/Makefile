.PHONY: all clean install-texlive

# Main LaTeX file
MAIN_TEX = writing/hw5_writing.tex

# Default target
all: $(MAIN_TEX:.tex=.pdf)

# Compile LaTeX to PDF using XeLaTeX
%.pdf: %.tex
	xelatex -interaction=nonstopmode -output-directory=$(dir $<) $<
	xelatex -interaction=nonstopmode -output-directory=$(dir $<) $<

# Clean generated files
clean:
	rm -f writing/*.aux writing/*.log writing/*.out writing/*.synctex.gz

# Install TeX Live on Ubuntu/Debian
install-texlive:
	sudo apt-get update
	sudo apt-get install -y texlive-xetex texlive-latex-recommended texlive-latex-extra texlive-science

# Install TeX Live on macOS (using Homebrew)
install-texlive-mac:
	brew install --cask mactex 