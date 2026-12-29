# mk/local.mk: the consumer hook of this repository (MK-LOCAL).
# sync never touches this file. The workspace targets live here.
#
# Keep the recipes in the portable make subset: no $(shell), no !=
# assignments (Apple ships GNU make 3.81, which lacks !=). REPOS
# holds a command, not its output; recipes run it themselves.

ORG	= FuguBSD
DIR	= Projects
REPOS	= gh repo list $(ORG) --limit 1000 --json name --jq '.[].name'

clone:
	@mkdir -p $(DIR)
	@$(REPOS) | while read -r r; do \
		test -d $(DIR)/$$r || gh repo clone $(ORG)/$$r $(DIR)/$$r; \
	done
	@perl scripts/wiki.pl init

pull:
	@for d in $(DIR)/*/; do \
		echo "==> $$d"; \
		git -C $$d pull --ff-only || true; \
	done

list:
	@$(REPOS)

# LIB-CANDIDATE: report each undelivered rule candidate with its age.
# It exits zero without a library clone, so a checkout that has not
# run make clone still passes make check.
rule-candidates:
	@perl scripts/wiki.pl candidates

# WS-SESSION: the yardstick of the session discipline. It reads the
# session traces under ~/.claude/projects/, so it stays out of make
# check: no gate depends on a trace of the operator HOME.
traces:
	@perl scripts/traces.pl

.PHONY: clone pull list
.PHONY: rule-candidates traces
