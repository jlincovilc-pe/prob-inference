# Copied to a course's labs/ directory (e.g. courses/<name>/labs/), which is
# gitignored from the course's own git tracking and is itself a separate,
# independent git repo (same pattern courses/<name>/ uses relative to the
# monorepo). The student scripts in scripts/ are written by the course's
# `make assemble` (course-assemble.sh + labs-student-script.sh, straight from
# topics/); this Makefile only turns them into notebooks.

REPO_ROOT  := $(realpath $(CURDIR)/../../..)

.PHONY: notebooks clean

# ── notebooks ─────────────────────────────────────────────────────────────────
# Converts scripts/*.jl -> notebooks/*.ipynb via Literate.jl, one notebook per
# script, executed so committed notebooks include real output/plots. The
# notebook is generated from the student script itself, so they match 1-1.
# Run `make assemble` in the course first if topic labs changed.
#
# Requires a local Julia install with the Literate package -- NOT available in
# the toolbox_r Docker container. Run this target directly on the host, e.g.:
#   cd courses/<name>/labs && make notebooks
# not via `docker exec toolbox_r make notebooks`.
#
# Scripts find data/ next to scripts/ and notebooks/ (path_root is rewritten
# to use @__DIR__ by labs-student-script.sh), so students need neither git nor
# a cloned repo (a ZIP download works), and data/ needs a local copy here --
# blunt full copy of the datasets, same approach course-assemble.sh uses for
# shared/. Each dataset's `scripts/` subdir (data-generation code, mirroring
# cases/<name>/scripts/) is excluded -- students only need the datasets
# themselves, not how they were generated.

notebooks:
	rm -rf data
	rsync -a --exclude='scripts/' $(REPO_ROOT)/data/ data/
	julia --project=. $(REPO_ROOT)/shared/scripts/labs-notebooks.jl scripts notebooks

# scripts/ is not removed: it's written by `make assemble`, not by this Makefile.
clean:
	rm -rf notebooks data
