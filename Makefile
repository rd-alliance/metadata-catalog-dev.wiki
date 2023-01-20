SHELL = zsh
NAME = MSCWG-Final-Report
DATE = $(shell date -I)

.PHONY: html pdf docx clean distclean
.INTERMEDIATE: $(NAME)-tmp.md

all: html pdf

html: $(NAME).html

$(NAME).html: $(NAME).md
	cp $(NAME).md $(NAME)-tmp.md
	echo "\n# References {-}\n" >> $(NAME)-tmp.md
	sed -i 's@\\thinspace @\&nbsp;@g' $(NAME)-tmp.md
	pandoc $(NAME)-tmp.md -t html5 -o $(NAME).html -s -N --toc --toc-depth=2 --citeproc
	rm $(NAME)-tmp.md

pdf: $(NAME).pdf

$(NAME).tex: $(NAME).md
	cp $(NAME).md $(NAME)-tmp.md
	sed -i 's@https://raw\.githubusercontent\.com/wiki/rd-alliance/metadata-catalog-dev/@@g' $(NAME)-tmp.md
	pandoc $(NAME)-tmp.md -o $(NAME).tex -s -N --toc --toc-depth=2 -V links-as-notes -V ragged -V documentclass="memoir" -V classoption="oneside" -V biblio-style="chicago-authordate" -V biblio-title="References" -V header-includes="\usepackage[authordate]{biblatex-chicago}\chapterstyle{ell}\pagestyle{plain}" -V header-includes="\usepackage{graphbox,rdamsdwg}" --biblatex
	sed -i 's@\\maketitle@\\maketitle\n\\thispagestyle{empty}%\n\\vfill\n\\begin{center}\n\\includegraphics[align=c,height=3cm]{RDA_Logotype_CMYK}\\qquad\\MSDWGLogo\n\\end{center}@' $(NAME).tex
	sed -i 's@\\tableofcontents@\\newpage\\tableofcontents*@' $(NAME).tex

$(NAME).pdf: $(NAME).tex
	latexmk -lualatex -quiet $(NAME).tex

draft: $(NAME)_$(DATE).pdf
	
$(NAME)_$(DATE).tex: $(NAME).md
	pandoc $(NAME).md -o $(NAME)_$(DATE).tex -s -N --toc --toc-depth=2 -V links-as-notes -V documentclass="memoir" -V classoption="oneside" -V biblio-style="chicago-authordate" -V biblio-title="References" -V header-includes="\usepackage[authordate]{biblatex-chicago}\chapterstyle{ell}\pagestyle{plain}" -V header-includes="\usepackage{embedfile}\embedfile[desc=Markdown source of this document]{$(NAME).md}" --biblatex
	sed -i 's@\\tableofcontents@\\newpage\\tableofcontents*@' $(NAME)_$(DATE).tex

$(NAME)_$(DATE).pdf: $(NAME)_$(DATE).tex
	latexmk -lualatex -quiet $(NAME)_$(DATE).tex

docx: $(NAME).docx

$(NAME).docx: $(NAME).md
	cp $(NAME).md $(NAME)-tmp.md
	sed -i 's@https://raw\.githubusercontent\.com/wiki/rd-alliance/metadata-catalog-dev/@@g' $(NAME)-tmp.md
	sed -i 's@{#tbl:[^}]*}@@g' $(NAME)-tmp.md
	pandoc $(NAME)-tmp.md -o $(NAME).docx -N --toc --toc-depth=2 -V links-as-notes

clean:
	rm -f $(NAME)-tmp.md
	test -e $(NAME).tex || test -e $(NAME)_$(DATE).tex && latexmk -bibtex -c; exit 0

distclean: clean
	@touch $(NAME).{html,tex,pdf} $(NAME)_$(DATE).{tex,pdf}
	rm $(NAME).{html,tex,pdf} $(NAME)_$(DATE).{tex,pdf}
