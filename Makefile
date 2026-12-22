HUGO := hugo --source exampleSite --themesDir ../..

.DEFAULT_GOAL := help
.PHONY: help serve build lint clean

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-8s %s\n", $$1, $$2}'

serve: ## Run the demo site with live reload on localhost:1313
	$(HUGO) server

build: ## Build the demo site into exampleSite/public
	$(HUGO) --gc --minify

lint: ## Run all pre-commit hooks on all files
	pre-commit run --all-files

clean: ## Remove build output
	rm -rf exampleSite/public exampleSite/resources/_gen public resources/_gen
