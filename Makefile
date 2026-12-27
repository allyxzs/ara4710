CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4710-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4710 demo
grafico:
	./bin/ara4710 grafico assets/grafico.svg
serve:
	./bin/ara4710 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4710 demo
	./bin/ara4710 grafico /tmp/ara4710-grafico.svg
	diff assets/grafico.svg /tmp/ara4710-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4710-bin
clean:
	rm -f bin/ara4710-bin
