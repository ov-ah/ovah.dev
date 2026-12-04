SRC := $(wildcard src/*.md)
OUT := $(SRC:src/%.md=out/%.html)
NAV := $(foreach f,$(SRC),[<a href="$(basename $(notdir $(f))).html">$(shell lowdown -X title $(f))</a>])

all: $(OUT) out/style.css out/logo.png

out/%.html: src/%.md tmpl/page.html
	@mkdir -p $(@D)
	lowdown -s --template tmpl/page.html -M 'nav:$(NAV)' -o $@ $<

out/style.css: style.css
	cp $< $@

out/logo.png: logo.png
	cp $< $@
