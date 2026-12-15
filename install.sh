#!/bin/sh
# Link every skill in this repo, or in the directory given with -s, into each AI
# harness skill directory.
# Skills cross-reference each other (../<name>/SKILL.md), so all are linked or none.

set -u

# With CDPATH set, cd may print the directory or go elsewhere, so each cd clears it.

usage() {
	echo "Usage: $(basename "$0") [-p] [-s source_dir] [skills_dir ...]" >&2
	echo "  -p             only remove links left by deleted skills; link nothing" >&2
	echo "  -s source_dir  link the skills in source_dir instead of this repo's" >&2
	echo "  With no skills_dir, link into ~/.claude/skills and ~/.gemini/antigravity-cli/skills" >&2
	echo "  when the harness is present." >&2
	exit 1
}

source_dir=""
prune_only=0
while [ "$#" -gt 0 ]; do
	case "$1" in
		-h | --help) usage ;;
		-p)
			prune_only=1
			shift
			;;
		-s)
			[ -n "${2:-}" ] || {
				echo "Error: -s needs a source directory" >&2
				usage
			}
			source_dir="$2"
			shift 2
			;;
		-*)
			echo "Error: unknown option: $1" >&2
			usage
			;;
		*) break ;;
	esac
done

# Taken as a target, a misplaced -s would link this repo's skills into source_dir.
for target_dir in "$@"; do
	case "${target_dir}" in
		-*)
			echo "Error: options must come before skills_dir: ${target_dir}" >&2
			usage
			;;
	esac
done

if [ -n "${source_dir}" ]; then
	# Symlinks stay unresolved (no pwd -P) so that links already made through the
	# given path are recognized.
	SKILLS_DIR="$(CDPATH= cd -- "${source_dir}" && pwd)" || {
		echo "Error: skills directory not found: ${source_dir}" >&2
		exit 1
	}
else
	REPO_DIR="$(CDPATH= cd -- "$(dirname "$0")" && pwd -P)"
	SKILLS_DIR="${REPO_DIR}/skills"
	[ -d "${SKILLS_DIR}" ] || {
		echo "Error: skills directory not found: ${SKILLS_DIR}" >&2
		exit 1
	}
fi

# Remove dangling links that point into SKILLS_DIR; leave links from other sources alone.
prune_dangling() {
	prune_status=0
	for link in "$1"/*; do
		[ -L "${link}" ] && [ ! -e "${link}" ] || continue
		case "$(readlink "${link}")" in
			"${SKILLS_DIR}"/*)
				rm "${link}" || {
					echo "Error: failed to remove dangling link ${link}" >&2
					prune_status=1
				}
				;;
		esac
	done
	return "${prune_status}"
}

# Link all skills or none: check every name before linking, and undo this run's
# links if one fails. A taken name is refused rather than backed up, because a
# backup left in a skills directory would load as another skill.
install_into() {
	target_dir="$1"
	mkdir -p "${target_dir}" || {
		echo "Error: cannot create ${target_dir}" >&2
		return 1
	}
	prune_dangling "${target_dir}" || return 1

	# The function's own arguments hold the names to link, so any character is safe.
	set --
	conflicts=0
	for skill_dir in "${SKILLS_DIR}"/*/; do
		[ -f "${skill_dir}SKILL.md" ] || continue
		name="${skill_dir%/}"
		name="${name##*/}"
		origin="${SKILLS_DIR}/${name}"
		target="${target_dir}/${name}"
		[ -L "${target}" ] && [ "$(readlink "${target}")" = "${origin}" ] && continue
		if [ -e "${target}" ] || [ -L "${target}" ]; then
			echo "Error: ${target} already exists and is not a link to ${origin}" >&2
			conflicts=1
			continue
		fi
		set -- "$@" "${name}"
	done
	[ "${conflicts}" -eq 0 ] || {
		echo "Error: nothing linked into ${target_dir}; move the entries above and rerun" >&2
		return 1
	}

	linked=0
	for name in "$@"; do
		ln -s "${SKILLS_DIR}/${name}" "${target_dir}/${name}" || {
			echo "Error: failed to link ${SKILLS_DIR}/${name} to ${target_dir}/${name}; undoing this run" >&2
			for undo_name in "$@"; do
				[ "${linked}" -gt 0 ] || break
				rm "${target_dir}/${undo_name}" ||
					echo "Error: failed to remove ${target_dir}/${undo_name}" >&2
				linked=$((linked - 1))
			done
			return 1
		}
		linked=$((linked + 1))
	done
}

if [ "$#" -eq 0 ]; then
	if command -v claude > /dev/null 2>&1 || [ -d "${HOME}/.claude" ]; then
		set -- "$@" "${HOME}/.claude/skills"
	fi
	if command -v agy > /dev/null 2>&1 || [ -d "${HOME}/.gemini" ]; then
		set -- "$@" "${HOME}/.gemini/antigravity-cli/skills"
	fi
	[ "$#" -gt 0 ] || {
		echo "Error: no harness found (~/.claude or ~/.gemini); pass a skills directory" >&2
		exit 1
	}
fi

result=0
for target_dir in "$@"; do
	if [ "${prune_only}" -eq 1 ]; then
		prune_dangling "${target_dir}" || result=1
	else
		install_into "${target_dir}" || result=1
	fi
done
exit "${result}"
