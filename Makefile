include .mermaid/Makefile.mk
include .typst/Makefile.mk
include .screenshot-puppeteer/Makefile.mk
include .screenshot-server/Makefile.mk

VP ?= vp

.PHONY: ready-generate
ready-generate:
	$(VP) check
	$(VP) test

.PHONY: ready-docs
ready-docs:
	$(MAKE) mermaid-render
	$(MAKE) typst-render
	$(MAKE) screenshot-server-start
	$(MAKE) screenshot-puppeteer
	$(MAKE) screenshot-server-stop

.PHONY: build
build:
	$(VP) run build

.PHONY: ready
ready: ready-generate build ready-docs
