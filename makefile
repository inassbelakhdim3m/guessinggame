.PHONY: all README.md

all: README.md

README.md:
	@echo '# Guessing Game' > README.md
	@echo '' >> README.md
	@echo "Date and time make was run: $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo '' >> README.md
	@echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d '[:space:]')" >> README.md
