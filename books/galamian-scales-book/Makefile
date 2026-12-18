PYTHON ?= python3
export PYTHONDONTWRITEBYTECODE = 1

.PHONY: editions arpeggios book volumes snippet chapter check generate-scale
book:
	$(PYTHON) scripts/build.py book
volumes:
	$(PYTHON) scripts/build.py book --volumes-only
editions: check
	$(PYTHON) scripts/editions.py
arpeggios:
	$(PYTHON) scripts/arpeggios.py
snippet:
	$(PYTHON) scripts/build.py snippet --source "$(SOURCE)"
chapter:
	$(PYTHON) scripts/build.py chapter --source "$(SOURCE)"
check:
	$(PYTHON) scripts/scales.py check
	$(PYTHON) scripts/arpeggios.py --format check
	$(PYTHON) scripts/exercises.py
generate-scale:
	$(PYTHON) scripts/scales.py generate --tonic "$(TONIC)" --octave "$(OCTAVE)" --mode "$(MODE)" --clef "$(or $(CLEF),treble)" --output "$(OUTPUT)"
