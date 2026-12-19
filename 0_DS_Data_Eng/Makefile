py = python
pr_h = printf '\n\n\033[1;36m=== %s ===\033[0m\n' '$(1)'
pr_e = printf '\n\033[1;38;5;166m=== %s ===\033[0m\n' '$(1)'

clear:
	clear

clean-pycache:
	find . -type d -name '__pycache__' -prune -exec rm -rf {} +

test00: clear
	bash ex00/setup.sh

test00-install_check:
	psql --version

test00-serverup_check:
	systemctl status postgresql

test00-userlist_check:
	sudo -u postgres psql -c '\du'

test00-datatablelist_check:
	sudo -u postgres psql -l

test00-deleteuser:
	sudo -u postgres dropuser kaykin

test01: clear
	@$(call pr_h, STANDART TEST)
	PYTHONPATH=. $(py) tester/ex01tester.py

test02: clear
	@$(call pr_h, STANDART TEST)
	PYTHONPATH=. $(py) tester/ex02tester.py

test03: clear
	@$(call pr_h, STANDART TEST)
	PYTHONPATH=. $(py) tester/ex03tester.py
	@$(call pr_e, TRY TO INITILIZE WITH ID)
	$(py) -c "from ex03.new_student import Student; student = Student(name = 'Edward', surname = 'agle', id = 'toto'); print(student)"

install: clear
	pip install pillow numpy pathlib flake8 pandas matplotlib 

create:
	rm -rf .venv
	python -m venv .venv

# activate:
# 	source .venv/bin/activate
#   source .venv/Scripts/activate

# deactivate:
# 	source .deactivate

norm: clear
	flake8 ex00/statistics.py \
	ex01/in_out.py \
	ex02/callLimit.py \
	ex03/new_student.py

.ONESHELL:
fix-index:
	@root=$$(git rev-parse --show-toplevel) || exit 1
	@stamp=$$(date +%Y%m%d-%H%M%S)
	@gitdir="$$root/.git"
	@backup="$$gitdir/recovery-$$stamp"
	@if [ -e "$$gitdir/index.lock" ]; then echo "Git index is locked: $$gitdir/index.lock"; exit 1; fi
	@mkdir -p "$$backup"
	@cp -a "$$gitdir/objects" "$$backup/objects" 2>/dev/null || true
	@cp -a "$$gitdir/refs" "$$backup/refs" 2>/dev/null || true
	@[ ! -f "$$gitdir/index" ] || cp -p "$$gitdir/index" "$$backup/index" 2>/dev/null || true
	@find "$$gitdir/objects" -type f -size 0 -delete 2>/dev/null || true
	@find "$$gitdir/refs" -type f -size 0 -delete 2>/dev/null || true
	@for file in "$$gitdir/refs/heads/master" "$$gitdir/refs/remotes/origin/master" "$$gitdir/refs/remotes/origin/HEAD"; do if [ -f "$$file" ]; then value=$$(cat "$$file" 2>/dev/null); case "$$value" in *[!0]*) ;; *) rm -f "$$file";; esac; fi; done
	@if ! git -C "$$root" status >/dev/null 2>&1; then rm -f "$$gitdir/index"; fi
	@git -C "$$root" fetch origin --prune
	@if git -C "$$root" rev-parse --verify origin/master >/dev/null 2>&1; then git -C "$$root" symbolic-ref HEAD refs/heads/master; git -C "$$root" update-ref refs/heads/master refs/remotes/origin/master; git -C "$$root" reset --mixed HEAD; fi
	@git -C "$$root" status --short | head -40
	@echo "Recovery backup: $$backup"

# git clone your-project temp-copy
# cd temp-copy
# git remote set-url origin <new-remote-url>
# # make changes, commit
# git push origin --all
# git push origin --tags