#!/bin/bash

# Build script for Fundamentals of Generative AI LaTeX book.
#
# The book is split into one file per chapter (src/chapters/NN-*.tex).
# src/book.tex holds the preamble and pulls the chapters in with \include.
#
# Usage:
#   scripts/build-pdf.sh             Build the full book (clean build).
#   scripts/build-pdf.sh 05          Build only chapter 05.
#   scripts/build-pdf.sh 05 09       Build only chapters 05 and 09.
#
# A chapter is selected by the start of its file name, so "05" or
# "05-pretraining" both match chapters/05-pretraining-at-scale.tex.
#
# A chapter-only build uses \includeonly. Chapter numbers, page numbers,
# and references to other chapters come from the .aux files of the last
# full build, so a full build runs first if none exists yet.
# Output is always src/book.pdf.

set -e  # Exit on any error

cd "$(dirname "$0")/../src"

full_build() {
    echo "Building Fundamentals of Generative AI PDF (full book)..."

    # Clean up any previous build artifacts
    rm -f *.aux *.log *.out *.toc *.pdf chapters/*.aux

    # Three passes: pass 2 writes the table of contents, which adds
    # pages and shifts every page number after it; pass 3 picks up the
    # shifted numbers.
    for pass in first second third; do
        echo "Running pdflatex ($pass pass)..."
        pdflatex -interaction=nonstopmode book.tex
    done
}

chapter_build() {
    only=""
    for prefix in "$@"; do
        matches=(chapters/"$prefix"*.tex)
        if [ ! -f "${matches[0]}" ]; then
            echo "❌ Error: no chapter file matches '$prefix' in src/chapters/"
            exit 1
        fi
        if [ "${#matches[@]}" -gt 1 ]; then
            echo "❌ Error: '$prefix' matches more than one chapter: ${matches[*]}"
            exit 1
        fi
        name="${matches[0]%.tex}"
        only="${only:+$only,}$name"
    done

    if [ ! -f book.aux ]; then
        echo "No previous full build found; building the full book first..."
        full_build
    fi

    echo "Building only: $only"
    for pass in first second third; do
        echo "Running pdflatex ($pass pass)..."
        pdflatex -interaction=nonstopmode -jobname=book "\includeonly{$only}\input{book.tex}"
    done
}

if [ "$#" -eq 0 ]; then
    full_build
else
    chapter_build "$@"
fi

# Check if PDF was created successfully
if [ -f "book.pdf" ]; then
    echo "✅ PDF built successfully: src/book.pdf"
    echo "📄 File size: $(du -h book.pdf | cut -f1)"
else
    echo "❌ Error: PDF was not created"
    exit 1
fi

echo "🎉 Build complete!"
