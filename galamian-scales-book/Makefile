PYTHON ?= python3
export PYTHONDONTWRITEBYTECODE = 1

.PHONY: book snippet chapter check generate-scale
book:
	$(PYTHON) scripts/build.py book
snippet:
	$(PYTHON) scripts/build.py snippet --source "$(SOURCE)"
chapter:
	$(PYTHON) scripts/build.py chapter --source "$(SOURCE)"
check:
	$(PYTHON) scripts/scales.py check
generate-scale:
	$(PYTHON) scripts/scales.py generate --tonic "$(TONIC)" --octave "$(OCTAVE)" --mode "$(MODE)" --clef "$(or $(CLEF),treble)" --output "$(OUTPUT)"
