# Development & Writing Guidelines

This repository contains a collection of guidelines for software development and technical writing. The goal is to establish a clear, consistent, and high-quality standard for all projects.

## Skills

Loaded on demand. Each skill is a `skills/<name>/SKILL.md` file.

- **[Programming](./skills/programming/SKILL.md)**: Language-independent principles for writing, refactoring, and reviewing code. Shell Standards and Java Defaults build on it.
- **[Shell Standards](./skills/shell-standards/SKILL.md)**: Output discipline, implementation patterns, and naming for shell scripts.
- **[Java Defaults](./skills/java-defaults/SKILL.md)**: Default configurations, dependencies, and testing conventions for Java projects.
- **[Writing](./skills/writing/SKILL.md)**: Core principles for plain, clear Korean writing and editing. Technical Writing builds on it.
- **[Technical Writing](./skills/technical-writing/SKILL.md)**: Terminology and documentation conventions for technical writing in Korean. Builds on Writing.
- **[Pedagogical Principles](./skills/pedagogical-principles/SKILL.md)**: Core pedagogical principles for designing and reviewing educational materials.
- **[Workbook Authoring](./skills/workbook-authoring/SKILL.md)**: Guidelines, dialogue structure, tags, and review checklist for workbook authoring. Builds on Pedagogical Principles and Technical Writing.

## Install

```sh
git clone https://github.com/kizoo69/guide.git
cd guide
./install.sh
```

`install.sh` symlinks every skill into each harness it finds: `~/.claude/skills/` (Claude Code) and `~/.gemini/antigravity-cli/skills/` (Antigravity CLI). To link into another directory, pass it as an argument: `./install.sh <skills_dir>`.

To link skills kept outside this clone, name their directory with `-s`, before any `<skills_dir>`: `./install.sh -s <source_dir> [skills_dir ...]`. It links only the skills in `<source_dir>`, under the same rules as below. Use the same path on every run: links are matched by path, and symlinks in it are not resolved.

`-p` only removes links left by deleted skills and links nothing. When a skill moves from one source to another, run it for the old source first; otherwise the dangling link blocks the new one.

- Skills refer to each other by relative path, so all of them are linked or none.
- Links point into the clone. Edits apply without reinstalling (a new session may be needed); `git pull` is the update.
- Run `./install.sh` again after moving the clone or adding a skill. It is safe to rerun and removes links left by deleted skills.
- If another entry already holds a skill's name, nothing is linked into that directory. The entry is left alone and reported; move it and rerun.
- If a link fails partway, the links made in that run are removed.

## Uninstall

```sh
./uninstall.sh
```

Removes only the links that point into this clone. Skills from other sources, including links made with `-s`, stay.
