CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5936-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5936 demo
grafico:
	./bin/ara5936 grafico assets/grafico.svg
serve:
	./bin/ara5936 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5936 demo
	./bin/ara5936 grafico /tmp/ara5936-grafico.svg
	diff assets/grafico.svg /tmp/ara5936-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5936-bin
clean:
	rm -f bin/ara5936-bin
