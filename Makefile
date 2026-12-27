CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5049-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5049 demo
grafico:
	./bin/ara5049 grafico assets/grafico.svg
serve:
	./bin/ara5049 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5049 demo
	./bin/ara5049 grafico /tmp/ara5049-grafico.svg
	diff assets/grafico.svg /tmp/ara5049-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5049-bin
clean:
	rm -f bin/ara5049-bin
