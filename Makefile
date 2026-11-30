PDFLATEX = pdflatex -interaction=nonstopmode

.PHONY: all paper1 paper2 paper3 paper4 paper5 clean

all: paper1 paper2 paper3 paper4 paper5

paper1:
	cd papers/Paper_I && $(PDFLATEX) Paper_I.tex && $(PDFLATEX) Paper_I.tex && $(PDFLATEX) Paper_I.tex
	cp papers/Paper_I/Paper_I.pdf pdf/Paper_I.pdf

paper2:
	cd papers/Paper_II && $(PDFLATEX) Paper_II.tex && $(PDFLATEX) Paper_II.tex && $(PDFLATEX) Paper_II.tex
	cp papers/Paper_II/Paper_II.pdf pdf/Paper_II.pdf

paper3:
	cd papers/Paper_III && $(PDFLATEX) Paper_III.tex && $(PDFLATEX) Paper_III.tex && $(PDFLATEX) Paper_III.tex
	cp papers/Paper_III/Paper_III.pdf pdf/Paper_III.pdf

paper4:
	cd papers/Paper_IV && $(PDFLATEX) Paper_IV.tex && $(PDFLATEX) Paper_IV.tex && $(PDFLATEX) Paper_IV.tex
	cp papers/Paper_IV/Paper_IV.pdf pdf/Paper_IV.pdf

paper5:
	cd papers/Paper_V && $(PDFLATEX) Paper_V.tex && $(PDFLATEX) Paper_V.tex && $(PDFLATEX) Paper_V.tex
	cp papers/Paper_V/Paper_V.pdf pdf/Paper_V.pdf

clean:
	find papers -type f \( -name '*.aux' -o -name '*.log' -o -name '*.out' -o -name '*.toc' -o -name '*.fls' -o -name '*.fdb_latexmk' \) -delete
