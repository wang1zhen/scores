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
.PHONY: yedie
yedie: | build/tmp
	mkdir -p build/yedie
	lilypond -dno-point-and-click -o build/yedie/yedie arrangements/yedie/ly/score.ly
.PHONY: tooi-sora-he
tooi-sora-he: | build/tmp
	python3 arrangements/tooi-sora-he/scripts/build_duo.py
moto-perpetuo:
	mkdir -p build/moto-perpetuo
	lilypond -dno-point-and-click -o build/moto-perpetuo/moto-perpetuo studies/moto-perpetuo/ly/moto-perpetuo.ly
.PHONY: kreutzer bach paganini vamos trott kreutzer-musescore bach-musescore paganini-musescore vamos-musescore trott-musescore
kreutzer: | build/tmp
	python3 books/kreutzer-etudes/build.py
bach paganini: | build/tmp
	python3 books/shared/volume.py $@
vamos: | build/tmp
	python3 books/vamos-double-stops/generate.py
	python3 books/vamos-double-stops/build.py
trott: | build/tmp
	python3 books/trott-double-stops/generate.py
	python3 books/trott-double-stops/build.py
kreutzer-musescore: | build/tmp
	python3 -m scripts.common.solo_export books/kreutzer-etudes $(if $(ALL),--all)
bach-musescore: | build/tmp
	python3 -m scripts.common.solo_export books/bach-cello-suites $(if $(ALL),--all)
paganini-musescore: | build/tmp
	python3 -m scripts.common.solo_export books/paganini-caprices $(if $(ALL),--all)
vamos-musescore: | build/tmp
	python3 books/vamos-double-stops/generate.py
	python3 -m scripts.common.solo_export books/vamos-double-stops $(if $(ALL),--all)
trott-musescore: | build/tmp
	python3 books/trott-double-stops/generate.py
	python3 -m scripts.common.solo_export books/trott-double-stops $(if $(ALL),--all)
.PHONY: solo-check
solo-check: | build/tmp
	for book in kreutzer-etudes bach-cello-suites paganini-caprices vamos-double-stops trott-double-stops; do \
	  python3 -m scripts.common.solo_export books/$$book --check || exit 1; done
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
