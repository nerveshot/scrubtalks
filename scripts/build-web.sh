#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
flutter clean
flutter build web --no-web-resources-cdn
