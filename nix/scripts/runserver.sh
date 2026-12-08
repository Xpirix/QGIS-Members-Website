#!/usr/bin/env bash
# The Django development server. It binds to localhost unless
# QGISMEMBERS_RUNSERVER_ADDR says otherwise.
set -euo pipefail

exec python "${MANAGE}" runserver "${QGISMEMBERS_RUNSERVER_ADDR:-127.0.0.1:8000}"
