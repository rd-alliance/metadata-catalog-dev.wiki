SHELL = zsh
NAME = MSCWG-Final-Report
DATE = $(shell date -I)

.PHONY: html pdf draft docx clean distclean
.INTERMEDIATE: $(NAME)-tmp.md

all: html pdf

html: $(NAME).html

pdf: $(NAME).pdf

draft: $(NAME)_$(DATE).pdf
	
docx: $(NAME).docx

$(NAME).html: $(NAME).md
	cp $(NAME).md $(NAME)-tmp.md
	echo "\n# References {-}\n" >> $(NAME)-tmp.md
	sed -i 's@\\thinspace @\&nbsp;@g' $(NAME)-tmp.md
	pandoc $(NAME)-tmp.md -t html5 -o $(NAME).html -s -N --toc --toc-depth=2 --citeproc
	rm $(NAME)-tmp.md

$(NAME).pdf: $(NAME).tex
	latexmk -lualatex -quiet $(NAME).tex

# Could add a DRAFT footer or watermark.
$(NAME)_$(DATE).pdf: $(NAME)_$(DATE).tex
	latexmk -lualatex -quiet $(NAME)_$(DATE).tex

$(NAME).tex $(NAME)_$(DATE).tex: $(NAME).md
	cp $(NAME).md $(NAME)-tmp.md
	sed -i 's@https://raw\.githubusercontent\.com/wiki/rd-alliance/metadata-catalog-dev/@@g' $(NAME)-tmp.md
	pandoc $(NAME)-tmp.md -o $@ --template=custom -N --toc --toc-depth=2 -V links-as-notes -V ragged -V documentclass="memoir" -V classoption="oneside" -V header-includes="\chapterstyle{ell}\pagestyle{plain}" -V header-includes="\usepackage{graphbox,rdamsdwg}" -V header-includes="\usepackage[type={CC},modifier={by},version={4.0}]{doclicense}"
	sed -i 's@\\maketitle@\\maketitle\n\\thispagestyle{empty}%\n\\vfill\n\\begin{center}\n\\includegraphics[align=c,height=3cm]{RDA_Logotype_CMYK}\\qquad\\MSDWGLogo\n\n\\bigskip\n\\begin{minipage}{\\dimexpr\\linewidth-11em\\relax}\n\\raggedyright\\noindent\\footnotesize All RDA Recommendations are under a Creative Commons Attribution 4.0 International (CC BY 4.0) and all authors, generators, contributors and users of RDA Recommendations are governed by these licensing regulations: \\url{http://creativecommons.org/licenses/by/4.0/}\\par\n\\end{minipage}\\hfill\n\\raisebox{\\dimexpr 0.5em-.5\\height\\relax}{\\includegraphics[width=10em]{\\doclicenseImageFileName}}\n\\end{center}@' $@
	sed -i 's@\\tableofcontents@\\newpage\\tableofcontents*@' $@
	sed -i 's@\(\\begin{longtable}\)@\\begin{table}[htp]\n\\vskip-.9\\baselineskip\n\1@' $@
	sed -i 's@\(\\end{longtable}\)@\\bottomrule\\noalign{}\n\1\n\\end{table}@' $@
	sed -i 's@\\label{works-cited}}@\\label{works-cited}}\n\\linksaslinks@' $@

$(NAME).docx: $(NAME).md
	cp $(NAME).md $(NAME)-tmp.md
	sed -i 's@https://raw\.githubusercontent\.com/wiki/rd-alliance/metadata-catalog-dev/@@g' $(NAME)-tmp.md
	pandoc $(NAME)-tmp.md -o $(NAME).docx -N --toc --toc-depth=2 -V links-as-notes

clean:
	rm -f $(NAME)-tmp.md
	test -e $(NAME).tex || test -e $(NAME)_$(DATE).tex && latexmk -bibtex -c; exit 0

distclean: clean
	@touch $(NAME).{html,tex,pdf} $(NAME)_$(DATE).{tex,pdf}
	rm $(NAME).{html,tex,pdf} $(NAME)_$(DATE).{tex,pdf}
