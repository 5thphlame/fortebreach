# fortebreach — task runner
SHELL := /bin/bash
.DEFAULT_GOAL := help

.PHONY: help check new-engagement new-session status

help:
	@echo "fortebreach — targets: check new-engagement new-session status"

check:
	@missing=0; \
	for f in CONTRACT.md README.md skills.md CHANGELOG.md ROADMAP.md PROVENANCE.md LICENSE .gitignore; do \
		[ -f "$$f" ] || { echo "MISSING $$f"; missing=1; }; \
	done; \
	[ $$missing -eq 0 ] && echo "structure OK" || exit 1

new-engagement:
	@[ -n "$(TARGET)" ] || { echo "Usage: make new-engagement TARGET=x"; exit 1; }
	@./scripts/new-engagement.sh "$(TARGET)"

new-session:
	@./scripts/new-session.sh "$(or $(TOPIC),session)"

status:
	@ls engagements/ 2>/dev/null || echo "No engagements yet"
