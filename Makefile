SRC := $(wildcard src/*.md)
OUT := $(SRC:src/%.md=out/%.html)

all: $(OUT) out/style.css

out/%.html: src/%.md tmpl/page.html
	@mkdir -p $(@D)
	lowdown -s --template tmpl/page.html -o $@ $<

out/style.css: style.css
	cp $< $@
