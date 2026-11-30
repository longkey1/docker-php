.DEFAULT_GOAL := help

repo := php

define build_git_branch
	git checkout master
	git fetch
	git branch -D $(1) || true
	git checkout -b $(1)
	sed -i -e "s@FROM $(repo):latest@FROM $(repo):$(1)@" Dockerfile
	git commit -am "Change base image to $(repo):$(1)" --allow-empty
	git push origin $(1) --force-with-lease
	git checkout master

endef

.PHONY: build
build: ## build latest and the two newest stable series
ifeq ($(strip $(tags)),)
	@tags=$$($(MAKE) --no-print-directory print-tags) && $(MAKE) build tags="$$tags"
else
	git fetch --all
	$(foreach tag,$(tags),$(call build_git_branch,$(tag)))
endif



.PHONY: help
help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'


.PHONY: print-tags
print-tags:
	@set -eu; \
	if [ -n "$(strip $(tags))" ]; then printf '%s\n' $(tags); exit 0; fi; \
	manifest=$$(curl --fail --silent --show-error --retry 3 --max-time 30 \
		"https://raw.githubusercontent.com/docker-library/official-images/master/library/$(repo)"); \
	series=$$(printf '%s\n' "$$manifest" \
		| awk -F '[ ,]+' '/^(Shared)?Tags: / { for (i = 2; i <= NF; i++) if ($$i ~ /^[0-9]+\.[0-9]+$$/) print $$i }' \
		| LC_ALL=C sort -uVr | sed -n '1,2p'); \
	set -- $$series; \
	if [ "$$#" -ne 2 ]; then echo "Could not determine two stable $(repo) series" >&2; exit 1; fi; \
	printf '%s\n' latest "$$@"
