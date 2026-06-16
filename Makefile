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

