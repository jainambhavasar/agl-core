AGL ?= ../agl
AGENT ?= $(AGL)/bin/agent
BUNDLE := agl-core.bundle
CORE := session-manager plugin-manager

.PHONY: all
all:
	$(MAKE) -C "$(AGL)" agent
	@set -eu; stage=$$(mktemp -d .stage.XXXXXX); \
	trap 'rm -rf "$$stage"' EXIT; \
	mkdir "$$stage/plugins"; cp bundle "$$stage/"; \
	for p in $(CORE); do cp "$(AGL)/plugins/$$p/agl.$$p.plugin" "$$stage/plugins/"; done; \
	"$(AGENT)" plugin bundle "$$stage" -o $(BUNDLE)
