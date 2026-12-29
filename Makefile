MANIFESTS ?= plugins/zsxoff/plugin.json plugins/zsxoff/kimi.plugin.json .agents/plugins/marketplace.json package.json

.PHONY: version
version:
ifndef TAG
	$(error TAG is required. Usage: make version TAG=0.1.0)
endif
	@printf '%s\n' '$(TAG)' | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+([-+][A-Za-z0-9.-]+)?$$' || { \
		echo "Invalid TAG '$(TAG)'. Expected SemVer without prefix, e.g. 0.1.0" >&2; exit 1; \
	}
	@for f in $(MANIFESTS); do \
		tmp="$$f.tmp" && jq --arg v '$(TAG)' '.version = $$v' "$$f" > "$$tmp" && mv "$$tmp" "$$f"; \
	done
	@printf '%s\n' \
		'git add $(MANIFESTS)' \
		"git commit -m 'chore: version $(TAG)'" \
		'git tag $(TAG)' \
		'git push' \
		'git push origin $(TAG)'
