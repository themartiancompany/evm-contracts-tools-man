# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL ?= bash
_VERSION ?= 0.0.92
_PROJECT=evm-contracts-tools
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_MAN_DOMAIN ?= $(_PROJECT).man.$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GH_PAGES_MAN_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)-man
_MAN_HTTP_URL ?= https://$(_MAN_DOMAIN)
PREFIX ?= /usr/local
DOC_DIR=$(DESTDIR)$(PREFIX)/share/doc/$(_PROJECT)
DATA_DIR=$(DESTDIR)$(PREFIX)/share/$(_PROJECT)
MAN_DIR?=$(DESTDIR)$(PREFIX)/share/man

MAN_FILES=\
  $(wildcard \
      *.1.rst)

DOCS_FILES=\
  $(wildcard \
      *.md)

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_EXE=\
  install \
    -vDm755
_INSTALL_DIR=\
  install \
    -vdm755

all: build-man

install: install-doc install-man

build-man:

	mkdir \
	  -p \
	  "build"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "build/variables.rst"; \
	_MAN_HTTP_URL="$(_MAN_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "true" ]]; then \
	  _MAN_HTTP_URL="$(_GHPAGES_HTTP_URL)"; \
	fi; \
	cp \
	  $(MAN_FILES) \
	  "variables.rst" \
	  "build"; \
	if [[ "$(_GITHUB_NS)" != ""  ]]; then \
	  sed \
	    "s|insert.domain.here|$${_MAN_HTTP_URL}|g" \
	    -i \
	    "build/variables.rst"; \
	fi; \
	make \
	  build-man-docutils

build-man-docutils:

	cd \
	  build; \
	echo \
	  "$${PWD}"; \
	for _file in $(MAN_FILES); do \
	  rst2man \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}"; \
	done

build-man-pandoc:

	cd \
	  build; \
	echo \
	  "$${PWD}"; \
	for _file in $(MAN_FILES); do \
	  pandoc \
	    --verbose \
	    -M \
	      "en" \
	    -f \
	      "rst" \
	    -t \
	      "man" \
	    -s \
	      "$${PWD}/$${_file}" \
	    -o \
	      "$${PWD}/$${_file%.rst}"; \
	done

build-gh-pages:

	make \
	  "build-man"; \
	cp \
	  "index.rst" \
	  *".html" \
	  *".css" \
	  "build"; \
	git \
	  init \
	    "build" \
	    --initial-branch \
	      "gh-pages" || \
	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)-man" \
	    --branch \
	      "gh-pages" \
	    "build" || \
	true; \
	git \
	  -C \
	    "build" \
	  remote \
	    add \
	      "origin" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)-man" || \
	true; \
	git \
	  -C \
	    "build" \
	  pull \
	    "origin" \
	      "gh-pages" || \
	true; \
	make \
	  build-gh-pages-pandoc; \
	cd \
	  build; \
	rm \
	  -vrf \
	  "dark-mode.css" \
	  *"tags.html" \
	  "$${PWD}/"*.1 \
	  "$${PWD}/"*".1.rst" \
	  "$${PWD}/"*".rst"; \
	git \
	  add \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build manual pages."

build-gh-pages-docutils:

	cd \
	  "build"; \
	for _file in $(MAN_FILES); do \
	  cat \
	    "$${_file%.rst}" | \
	    groff \
	      -mandoc \
	      -T \
	        "html" > \
	    "$${_file%.1.rst}.html"; \
	done; \
	rst2html \
	  "$${PWD}/index.rst" \
	  "$${PWD}/index.html"; \

build-gh-pages-pandoc:

	cd \
	  "build"; \
	for _file in $(MAN_FILES); do \
	  cat \
	    "$${PWD}/$${_file%.rst}" | \
	    groff \
	      -mandoc \
	      -T \
	        "html" > \
	    "$${PWD}/$${_file%.1.rst}.temp.html" || \
	  true; \
	  pandoc \
	    --verbose \
	    -f \
	      "html" \
	    -M \
	      "en" \
	    -H \
	      "$${PWD}/$${_file%.1.rst}.tags.html" \
	    -H \
	      "dark-mode.css" \
	    -s \
	      "$${PWD}/$${_file%.1.rst}.temp.html" \
	    -V \
	      maxwidth="80%" \
	    -o \
	      "$${PWD}/$${_file%.1.rst}.html" || \
	  true; \
	  rm \
	    -vrf \
	    "$${PWD}/$${_file%.1.rst}.temp.html"; \
	done; \
	rst2html \
	  --initial-header-level=2 \
	  "$${PWD}/index.rst" \
	  "$${PWD}/index.temp.html"; \
	pandoc \
	  --verbose \
	  -M \
	    "en" \
	  -f \
	    "html" \
	  -H \
	    "$${PWD}/index.tags.html" \
	  -H \
	    "dark-mode.css" \
	  -V \
	    title="" \
	  -V \
	    maxwidth="80%" \
	  -s \
	    "$${PWD}/index.temp.html" \
	  -o \
	    "$${PWD}/index.html" || \
	true; \
	rst2html \
	  --initial-header-level=2 \
	  "$${PWD}/AUTHORS.rst" \
	  "$${PWD}/AUTHORS.html"; \
	pandoc \
	  --verbose \
	  -M \
	    "en" \
	  -f \
	    "html" \
	  -H \
	    "$${PWD}/AUTHORS.tags.html" \
	  -H \
	    "dark-mode.css" \
	  -V \
	    title="" \
	  -V \
	    maxwidth="80%" \
	  -s \
	    "$${PWD}/AUTHORS.temp.html" \
	  -o \
	    "$${PWD}/AUTHORS.html" || \
	true; \
	rm \
	  -vrf \
	  "$${PWD}/AUTHORS.html" \
	  "$${PWD}/index.temp.html"


install-doc:

	# $(INSTALL_FILE) \
	#   $(DOC_FILES) \
	#   -t \
	#   $(DOC_DIR)
	$(INSTALL_FILE) \
	  "README.md" \
	  -t \
	  $(DOC_DIR)/README.man.md

install-man:

	$(_INSTALL_DIR) \
	  "$(MAN_DIR)/man1"
	if [[ ! -e "build" ]]; then \
	  make \
	    build-man; \
	fi
	for _file in $(MAN_FILES); do \
          $(_INSTALL_FILE) \
	    "$${PWD}/build/$${_file%.rst}" \
	    "$(MAN_DIR)/man1/$${_file%.rst}"; \
	done

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "build-gh-pages"; \
	cd \
	  "build"; \
	git \
	  push \
	    "origin" \
	    "gh-pages" \
	    --force

uninstall: uninstall-man

uninstall-man:

	for _file in $(MAN_FILES); do \
	  rm \
	    -vrf \
	    "$(MAN_DIR)/man1/$${_file%.rst}"; \
	done

.PHONY: build-man build-gh-pages install install-doc install-man publish publish-gh-pages uninstall uninstall-man
