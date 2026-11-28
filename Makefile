.PHONY: all pdf word clean

all: pdf word

pdf:
	mkdir -p output
	latexmk -xelatex -usebiber -interaction=nonstopmode -file-line-error -outdir=output main.tex
	cp output/main.pdf output/Laporan_Magang_2026_DBKLIK.pdf

word:
	bash scripts/export-word.sh

clean:
	latexmk -C -outdir=output main.tex || true
	rm -f output/*.pdf output/*.docx output/*.log output/*.aux output/*.bbl output/*.bcf output/*.blg output/*.run.xml
