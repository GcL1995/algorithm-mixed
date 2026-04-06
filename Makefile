SHELL := /bin/bash
.DEFAULT_GOAL := help

help:
	@printf "Targets:\n"
	@printf "  make help\n"
	@printf "  make doctor\n"
	@printf "  make tree\n"
	@printf "  make new LANG=python PLATFORM=leetcode ID=1 NAME=two_sum LEVEL=easy\n"
	@printf "  make run-python FILE=python/leetcode/easy/lc_0001_two_sum.py\n"
	@printf "  make run-go FILE=go/leetcode/lc_0001_two_sum.go\n"
	@printf "  make run-java FILE=java/leetcode/LC0001TwoSum.java\n"
	@printf "  make run-cpp FILE=cpp/leetcode/lc_0001_two_sum.cpp\n"
	@printf "  make test-python FILE=python/leetcode/easy/lc_0001_two_sum.py\n"
	@printf "  make format-python FILE=python/leetcode/easy/lc_0001_two_sum.py\n"

doctor:
	@command -v python3 >/dev/null && python3 --version || echo "python3: missing"
	@command -v pytest >/dev/null && pytest --version || echo "pytest: missing"
	@command -v ruff >/dev/null && ruff --version || echo "ruff: missing"
	@command -v javac >/dev/null && javac -version || echo "javac: missing"
	@command -v go >/dev/null && go version || echo "go: missing"
	@command -v g++ >/dev/null && g++ --version | head -n 1 || echo "g++: missing"

tree:
	@find . -maxdepth 3 -type d | sort

new:
	@./scripts/new_problem.sh "$(LANG)" "$(PLATFORM)" "$(ID)" "$(NAME)" "$(LEVEL)"

run-python:
	@python3 "$(FILE)"

test-python:
	@pytest "$(FILE)" -q

format-python:
	@ruff format "$(FILE)"

lint-python:
	@ruff check "$(FILE)"

run-go:
	@go run "$(FILE)"

run-java:
	@javac "$(FILE)"
	@java -cp "$(dir $(FILE))" "$(basename $(notdir $(FILE)))"

run-cpp:
	@mkdir -p bin
	@g++ -std=c++17 -O2 -Wall "$(FILE)" -o "bin/$(basename $(notdir $(FILE)))"
	@./bin/$(basename $(notdir $(FILE)))
