CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3981-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3981 demo
grafico:
	./bin/ara3981 grafico assets/grafico.svg
serve:
	./bin/ara3981 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3981 demo
	./bin/ara3981 grafico /tmp/ara3981-grafico.svg
	diff assets/grafico.svg /tmp/ara3981-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3981-bin
clean:
	rm -f bin/ara3981-bin
