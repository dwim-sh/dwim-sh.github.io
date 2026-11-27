# Builds the manual from a checkout of dwim, ../dwim unless DWIM says
# where:
#
#   make docs     docs/manual.html, the manual page as mandoc renders it,
#                 with the docs bar and the site's styles
#
# docs/index.html, the guide, is written by hand.

DWIM ?= ../dwim

docs:
	mandoc -T html -O style=docs.css $(DWIM)/man/dwim.1 \
	| sed -e 's|<title>DWIM(1)</title>|<title>dwim manual</title>|' \
	      -e 's|</head>|<link rel="stylesheet" href="bar.css"/><link rel="icon" href="../hero.png"/></head>|' \
	      -e '/<body>/r scripts/manual-header.html' \
	> docs/manual.html

.PHONY: docs
