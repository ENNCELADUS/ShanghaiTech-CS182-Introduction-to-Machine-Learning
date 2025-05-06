#!/bin/bash

# Script to compile LaTeX documents

cd writing
echo "Compiling LaTeX document with XeLaTeX..."
xelatex hw5_writing.tex

# Run twice for references
echo "Running second pass for references..."
xelatex hw5_writing.tex

echo "Compilation complete!"
echo "PDF file created at: $(pwd)/hw5_writing.pdf"

# Open the PDF (uncomment the line that matches your system)
# For Ubuntu/Linux:
# xdg-open hw5_writing.pdf

# For macOS:
# open hw5_writing.pdf

# For Windows (WSL):
# explorer.exe $(wslpath -w hw5_writing.pdf) 