UV ?= uv
PROJECT ?= haruhikage
BOOK := books/galamian-scales-book
export PYTHONDONTWRITEBYTECODE = 1
export TMPDIR := $(CURDIR)/build/tmp
export XDG_CACHE_HOME := $(CURDIR)/build/cache
WORKFLOW = $(UV) run --locked --cache-dir build/cache/uv python -m scripts.workflow

.PHONY: doctor score parts midi excerpt check-excerpt prepare-return import-musicxml book volumes moto-perpetuo snippet chapter check test ai-begin ai-finish musescore-check clean clean-cache
ai-begin:
	$(WORKFLOW) ai-begin --project "$(PROJECT)" $(if $(SOURCE),--source "$(SOURCE)")
ai-finish:
	$(WORKFLOW) ai-finish --project "$(PROJECT)"
musescore-check:
	$(WORKFLOW) musescore-check "$(SOURCE)"
doctor:
	$(WORKFLOW) doctor
score parts midi:
	$(WORKFLOW) build --project "$(PROJECT)" --target $@
excerpt:
	$(WORKFLOW) export-excerpt --project "$(PROJECT)" --part "$(PART)" --bars "$(BARS)" $(if $(OUTPUT),--output "$(OUTPUT)")
check-excerpt:
	$(WORKFLOW) check-excerpt --manifest "$(MANIFEST)" --edited "$(EDITED)" $(if $(ALLOW_CHANGES),--allow-changes)
prepare-return:
	$(WORKFLOW) prepare-return --manifest "$(MANIFEST)" --edited "$(EDITED)"
import-musicxml:
	$(WORKFLOW) import-musicxml "$(SOURCE)" --output "$(OUTPUT)"
book volumes:
	$(MAKE) -C $(BOOK) $@
moto-perpetuo:
	mkdir -p build/moto-perpetuo
	lilypond -dno-point-and-click -o build/moto-perpetuo/moto-perpetuo studies/moto-perpetuo/ly/moto-perpetuo.ly
snippet chapter:
	$(MAKE) -C $(BOOK) $@ SOURCE="$(abspath $(SOURCE))"
check: test
	$(MAKE) -C $(BOOK) check
test:
	$(UV) run --locked --cache-dir build/cache/uv python -m unittest discover -s tests -v
clean clean-cache:
	python3 -m scripts.clean $@ --project "$(PROJECT)" $(if $(filter 1,$(DRY_RUN)),--dry-run)

doctor score parts midi excerpt check-excerpt prepare-return import-musicxml book volumes moto-perpetuo snippet chapter test ai-begin ai-finish musescore-check: | build/tmp
build/tmp:
	mkdir -p $@
