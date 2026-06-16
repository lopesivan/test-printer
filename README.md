Crie um arquivo LaTeX simples:

### `teste-latex.tex`

```tex
\documentclass[12pt,a4paper]{article}

\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[brazil]{babel}
\usepackage{amsmath}

\title{Teste LaTeX para CUPS-PDF}
\author{Ivan Lopes}
\date{\today}

\begin{document}

\maketitle

Este documento foi gerado em \LaTeX, convertido para PostScript
e enviado para a impressora PDF da rede.

\[
    E = mc^2
\]

Servidor CUPS:

\begin{verbatim}
ipp://192.168.2.43:631/printers/PDF
\end{verbatim}

\end{document}
```

Agora adicione ao `Makefile`:

```make
LATEX_FILE = teste-latex
CUPS_HOST  = 192.168.2.43
CUPS_PORT  = 631
PRINTER    = PDF

.PHONY: latex-dvi
latex-dvi: ## Compile LaTeX to DVI
	latex $(LATEX_FILE).tex

.PHONY: latex-ps
latex-ps: latex-dvi ## Convert DVI to PostScript
	dvips -o $(LATEX_FILE).ps $(LATEX_FILE).dvi

.PHONY: print-latex-ps
print-latex-ps: latex-ps ## Send generated PostScript to network CUPS PDF printer
	lp -h $(CUPS_HOST):$(CUPS_PORT) -d $(PRINTER) $(LATEX_FILE).ps

.PHONY: clean-latex
clean-latex: ## Remove LaTeX temporary files
	rm -f $(LATEX_FILE).aux \
	      $(LATEX_FILE).dvi \
	      $(LATEX_FILE).log \
	      $(LATEX_FILE).ps
```

Uso:

```bash
make print-latex-ps
```

Fluxo:

```text
teste-latex.tex
    ↓ latex
teste-latex.dvi
    ↓ dvips
teste-latex.ps
    ↓ lp -h 192.168.2.43:631 -d PDF
CUPS-PDF
    ↓
PDF em ./remote/
```

