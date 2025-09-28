EMACS=emacs

ELS= bench.el $(wildcard benchmarks/*.el)
ELCS= $(ELS:%.el=%.elc)

build: $(ELCS)

clean:
	rm -f $(ELCS)

run: $(ELCS)
	$(EMACS) -Q -batch -l bench.elc -f bench-run

%.elc: %.el
	$(EMACS) -Q -batch -f batch-byte-compile $^

