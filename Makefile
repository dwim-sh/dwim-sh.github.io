# Builds the manual from MANUAL.md, the deep instructions:
#
#   make docs     docs/manual.html, the manual, with the docs bar and the
#                 site's styles
#
# docs/index.html, the guide, is written by hand.

docs:
	pandoc MANUAL.md --standalone --template scripts/manual.template.html \
	  --css docs.css --css bar.css --metadata title="dwim manual" \
	  -o docs/manual.html

.PHONY: docs
