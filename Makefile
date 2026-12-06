all:
	pdflatex --shell-escape tcc.tex
	-bibtex tcc
	pdflatex --shell-escape tcc.tex
	@for i in 1 2 3; do \
		grep -q "Rerun to get" tcc.log || break; \
		pdflatex --shell-escape tcc.tex; \
	done

clean:
	rm -f tcc.aux tcc.bbl tcc.blg tcc.brf tcc.fdb_latexmk tcc.fls tcc.idx tcc.ilg tcc.ind tcc.listing tcc.lof tcc.log tcc.lol tcc.loq tcc.lot tcc.out tcc.synctex.gz tcc.toc
	rm -f elementos-pre-textuais/*.aux elementos-textuais/*.aux elementos-pos-textuais/*.aux
	rm -rf _minted-tcc
