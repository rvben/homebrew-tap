.PHONY: check test check-formulas whitespace-check style test-install

PYTHON ?= python3

# The validate job of CI.
check: test check-formulas whitespace-check

test:
	$(PYTHON) -m unittest discover -s tests -v

# Fail if any managed formula differs from what its template and pinned
# version would render.
check-formulas:
	$(PYTHON) scripts/update_formulas.py --check

# Whitespace errors anywhere in the tree (diffed against the empty tree).
whitespace-check:
	git diff --check 4b825dc642cb6eb9a060e54bf8d69288fbee4904 HEAD

# brew style over every formula packaging/projects.json manages.
style:
	brew style $$($(PYTHON) -c "import json; print(' '.join(f'Formula/{name}.rb' for name in json.load(open('packaging/projects.json'))))")

# Install and test the managed formulas with the local Homebrew.
test-install:
	$(PYTHON) scripts/test_install.py
