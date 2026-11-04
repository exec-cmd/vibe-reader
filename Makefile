.DEFAULT_GOAL := help
.PHONY: help run gui cli build release check format fmt lint test ci measure vendor install clean

# Pass arguments to the CLI: make cli ARGS="list --json"
ARGS ?=
# Keep test data away from the real library: make run HOME_DIR=/tmp/vr
HOME_DIR ?=

ifneq ($(HOME_DIR),)
export VIBE_READER_HOME := $(HOME_DIR)
endif

help: ## Show this list
	@awk -F':.*## ' '/^[a-z-]+:.*## /{printf "  make %-9s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

run: ## Run the window (debug build)
	cargo run -p vibe-reader-gui -- $(ARGS)

gui: run ## Alias for run

cli: ## Run the CLI: make cli ARGS="--help"
	cargo run -p vibe-reader -- $(ARGS)

build: ## Debug build of all crates
	cargo build --workspace

release: ## Release build of all crates
	cargo build --release --workspace

check: format-check lint test ## Everything CI runs: fmt, clippy, tests

format: ## Format the code
	cargo fmt --all

fmt: format

format-check:
	cargo fmt --all --check

lint: ## Clippy with warnings as errors
	cargo clippy --workspace --all-targets -- -D warnings

test: ## Run all tests
	cargo test --workspace

ci: check ## Alias for check

measure: ## Window startup time (budget 700 ms)
	cargo run --release -p vibe-reader-gui -- --measure

vendor: ## Refresh vendored fonts and JS libs: make vendor ARGS=katex
	python3 scripts/vendor.py $(ARGS)

install: ## Install both binaries into ~/.cargo/bin
	cargo install --path src/cli
	cargo install --path src/gui

clean: ## Remove build output
	cargo clean
