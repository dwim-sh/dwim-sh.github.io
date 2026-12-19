# Builds the docs, and serves the site to look at:
#
#   make docs     docs/*.html, the pages of the docs, from docs/src with
#                 the bar, the sidebar and the contents of each page
#   make serve    the site at http://localhost:8000, after building the docs

docs:
	python3 scripts/build-docs.py

serve: docs
	python3 -m http.server 8000

.PHONY: docs serve
