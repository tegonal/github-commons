#!/usr/bin/env bash
#
#    __                          __
#   / /____ ___ ____  ___  ___ _/ /       This script is provided to you by https://github.com/tegonal/gradle-conventions
#  / __/ -_) _ `/ _ \/ _ \/ _ `/ /        Copyright 2026 Tegonal Genossenschaft, Switzerland <info@tegonal.com>
#  \__/\__/\_, /\___/_//_/\_,_/_/         It is licensed under Apache License, Version 2.0
#         /___/                           Please report bugs and contribute back your improvements
#
#                                         Version: v0.1.0-SNAPSHOT
###################################
set -euo pipefail
shopt -s inherit_errexit || { echo >&2 "ERROR: inherit_errexit requires bash version >=4.4" && exit 1; }
unset CDPATH
export GRADLE_CONVENTIONS_LATEST_VERSION='v6.1.0-SNAPSHOT'

if ! [[ -v scriptsDir ]]; then
	scriptsDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-$0}")" >/dev/null && pwd 2>/dev/null)"
	readonly scriptsDir
	source "$scriptsDir/dirs.source.sh"
fi

function findFilesToRelease() {
	find "$projectDir/src" \
		-not -name "*.doc.sh" \
		-type f \
		"$@"
}
