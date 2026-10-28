# Basic development functions for pylibftdi.

# Example:
#   make container && make lint && make test && make build

.PHONY: all
all: container test lint build

.PHONY: container
container:
	docker build -t pylibftdi-dev:latest .

IMAGE := pylibftdi-dev:latest
DOCKER_ARGS := \
	-v $$PWD:/app \
	-w /app \
	-e UV_PROJECT_ENVIRONMENT=/tmp/.venv
DOCKER_RUN := docker run --rm -t $(DOCKER_ARGS) $(IMAGE)

.PHONY: build
build:
	$(DOCKER_RUN) uv build

.PHONY: test
test:
	$(DOCKER_RUN) uv run pytest

.PHONY: lint
lint:
	$(DOCKER_RUN) bash -c 'uv run ruff format --check . && uv run ruff check src tests && uv run mypy src'

.PHONY: format
format:
	$(DOCKER_RUN) bash -c 'uv run ruff format . && uv run ruff check --fix src tests'

.PHONY: shell
shell:
	# Drop into a shell where e.g. `uv run python -m pylibftdi.examples.list_devices` etc can be run
	docker run --rm -it $(DOCKER_ARGS) $(IMAGE) bash

.PHONY: docs
docs:
	$(DOCKER_RUN) uv run --group docs sphinx-build -b html docs docout/html
	python3 -m webbrowser "file://$(abspath docout/html/index.html)"

.PHONY: clean
clean:
	# Ideally this would remove all relevant dev containers too...
	rm -rf dist/ docout/
