#!/usr/bin/env bash
#
# Run Composer on src/, inside Docker. You don't need PHP on your machine.
#
# Usage:
#   ./scripts/composer.sh require laravel/sanctum
#   ./scripts/composer.sh update
#
# After require or update, run ./scripts/redeploy.sh, in both modes.
# The pods use vendor/ from the image, not src/vendor, so the image must
# be rebuilt. Your editor sees the new packages in src/vendor right away.

# shellcheck source=scripts/_common.sh
source "$(dirname "${BASH_SOURCE[0]}")/_common.sh"

main() {
  require_tools docker
  require_docker
  [[ -f src/composer.json ]] || die "src/composer.json not found. Run ./scripts/setup.sh first."
  (($# > 0)) || die "Usage: ./scripts/composer.sh <command> [options]"

  docker_php composer "$@"
}

main "$@"
