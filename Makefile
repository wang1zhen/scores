UV ?= uv
export PYTHONDONTWRITEBYTECODE = 1
WORKFLOW = $(UV) run --locked --cache-dir build/cache/uv python -m scripts.workflow

.PHONY: doctor score parts midi excerpt check-excerpt prepare-return import-musicxml book snippet chapter check test ai-begin ai-finish musescore-check
ai-begin:
	$(WORKFLOW) ai-begin $(if $(SOURCE),--source "$(SOURCE)")
ai-finish:
	$(WORKFLOW) ai-finish
musescore-check:
	$(WORKFLOW) musescore-check "$(SOURCE)"
doctor:
	$(WORKFLOW) doctor
score parts midi:
	$(WORKFLOW) build --target $@
excerpt:
	$(WORKFLOW) export-excerpt --part "$(PART)" --bars "$(BARS)" $(if $(OUTPUT),--output "$(OUTPUT)")
check-excerpt:
	$(WORKFLOW) check-excerpt --manifest "$(MANIFEST)" --edited "$(EDITED)" $(if $(ALLOW_CHANGES),--allow-changes)
prepare-return:
	$(WORKFLOW) prepare-return --manifest "$(MANIFEST)" --edited "$(EDITED)"
import-musicxml:
	$(WORKFLOW) import-musicxml "$(SOURCE)" --output "$(OUTPUT)"
book:
	$(MAKE) -C galamian-scales-book book
snippet chapter:
	$(MAKE) -C galamian-scales-book $@ SOURCE="$(abspath $(SOURCE))"
check: test
	$(MAKE) -C galamian-scales-book check
test:
	$(UV) run --locked --cache-dir build/cache/uv python -m unittest discover -s tests -v
