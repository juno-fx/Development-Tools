.PHONY: env install lint format check

# shell
SHELL := /bin/bash

# Development targets
env:
	@ echo " >> Setting Up Node << "
	@ which pnpm > /dev/null || devbox add pnpm

install:
	@ echo " >> Running Node Install... << "
	@ pnpm install

lint:
	@ pnpm exec prettier -c src
	@ pnpm exec eslint src

format:
	@ pnpm exec prettier --write src
	@ pnpm exec eslint src --fix

check: lint format
