# One check and one publish target per component of multicz.toml.
REGISTRY ?= localhost:5000/hello
VERSION ?= dev

.PHONY: check-hello check-hello-chart publish-hello publish-hello-chart

check-hello:
	uv run pytest -q

check-hello-chart:
	helm lint charts/hello

publish-hello:
	docker build -t $(REGISTRY)/hello:$(VERSION) .
	docker push $(REGISTRY)/hello:$(VERSION)

publish-hello-chart:
	helm package charts/hello
	helm push hello-$(VERSION).tgz oci://$(REGISTRY)/charts
