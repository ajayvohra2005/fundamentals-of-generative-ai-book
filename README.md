# Fundamentals of Generative AI

## Overview
This book is an introduction to the fundamentals of Generative AI. The book attempts to be accessible to anyone with a high school math education, while maintaining reasonable rigor in conveying the fundamental concepts underpinning the complex topic of Generative AI. The core objective of this book is to be understandable by connecting the math to intuition, and by breaking down the math into simple steps. 

## How to Read

* **PDF Download:** Get the latest automatically built PDF from the [Releases page](../../releases/latest)
* **Open Access:** The raw source files (LaTex + PNG image files) are available in this repository under the `src/` folder.

## Project Structure
* `/src/book.tex`: The main LaTeX file. It holds the preamble and pulls in the parts below, in order.
* `/src/frontmatter`: The copyright page.
* `/src/chapters`: One LaTeX file per chapter (`01-introduction.tex` … `13-training-geospatial-foundation-models.tex`).
* `/src/backmatter`: The bibliography, shared by all chapters.
* `/src/images`: Images used in the book.
* `/scripts`: Any tools used to build the book (e.g., Pandoc scripts).

## Build the PDF
Requires a TeX Live install with the packages listed in `.github/workflows/build-pdf.yml`.

```bash
scripts/build-pdf.sh          # full book -> src/book.pdf
scripts/build-pdf.sh 05       # only chapter 05
scripts/build-pdf.sh 05 09    # only chapters 05 and 09
```

A chapter-only build keeps the book's chapter numbers, page numbers, and cross-chapter references, using the results of the last full build. If there is no full build yet, the script runs one first.

To add a chapter, create a file in `src/chapters/` and add an `\include{chapters/<name>}` line for it in `src/book.tex`.

Every push to `main` that changes `src/` builds the full book and publishes it as a GitHub release.

## Put it into Practice
To put this book into practice, checkout following:

* [AWS Deep Learning Desktop](https://github.com/aws-samples/aws-deep-learning-ami-ubuntu-dcv-desktop/tree/main)
* [MLOps on EKS](https://github.com/aws-samples/amazon-eks-machine-learning-with-terraform-and-kubeflow?tab=readme-ov-file#mlops-on-amazon-eks---comprehensive-guide)

## Feedback & Contributions
If you find a typo or have a suggestion, please open an **Issue** or submit a **Pull Request**.

## Copyright
Copyright © 2026 Ajay Vohra. This project is shared under the **CC BY-NC-ND 4.0** license. See [LICENSE.md](LICENSE.md) for details.
