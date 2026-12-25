A single-page, one-column resume for Data Engineer. It uses the base latex templates and fonts to provide ease of use and installation when trying to update the resume. The different sections are clearly documented and custom commands are used to provide consistent formatting. The three main sections in the resume are education, experience, and projects.

### Motivation

Managing a resume on Google Docs was hard and changing any formatting was too difficult since it had to be applied in multiple places.

Most currently available templates either focus on two columns, or are multiple pages long that didn't work well for career fairs or online applications.

### Build using Docker

The script starts Docker if it is not already running and stops it afterward
only if the script started it. Starting or stopping Docker may prompt for your
system password.

```sh
bash build.sh
```

To build manually, make sure the Docker daemon is running first:

```sh
docker build -t latex .
docker run --rm -i -v "$PWD":/data latex sh -c \
    "pdflatex Priyansh_Modi_Resume.tex && pdftoppm -r 150 -png -singlefile Priyansh_Modi_Resume.pdf preview"
```

### Preview

![Resume Screenshot](preview.png)

### License

MIT License - Copyright (c) 2026 Priyansh Modi
