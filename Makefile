MAIN    = main
OUT     = build
TEX_SRCS = main.tex
BIB_SRCS = bibliography.bib

all: $(OUT)/$(MAIN).pdf

$(OUT)/$(MAIN).pdf: $(TEX_SRCS) $(BIB_SRCS)
	@mkdir -p $(OUT)
	@latexmk -pdf -outdir=$(OUT) $(MAIN).tex

watch:
	@mkdir -p $(OUT)
	@latexmk -pdf -pvc -outdir=$(OUT) $(MAIN).tex

clean:
	@latexmk -C
	@rm -rf $(OUT)

fast-draft:
	@mkdir -p $(OUT)
	@latexmk -pdf -silent -halt-on-error -synctex=0 -outdir=$(OUT) $(MAIN).tex

.PHONY: all watch clean fast-draft
