#!/bin/bash
# Fix common misspellings with codespell.
# Presumes an installation of uv (see https://docs.astral.sh/uv/).

exec uvx codespell@2.4.3 --config=.codespellrc "$@"
