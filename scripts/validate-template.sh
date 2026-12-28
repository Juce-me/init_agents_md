#!/bin/sh

set -eu
LC_ALL=C
export LC_ALL

repo_root=$(git rev-parse --show-toplevel)
cd "$repo_root"

fail() {
    printf 'ERROR: %s\n' "$*" >&2
    exit 1
}

require_file() {
    [ -f "$1" ] || fail "missing required file: $1"
    git ls-files --error-unmatch -- "$1" >/dev/null 2>&1 || fail "required file must be tracked or staged: $1"
}

version_value() {
    file=$1
    prefix=$2
    value=$(awk -v prefix="$prefix" '
        index($0, prefix) == 1 {
            count++
            value = substr($0, length(prefix) + 1)
        }
        END {
            if (count == 1) {
                print value
            }
        }
    ' "$file")

    count=$(awk -v prefix="$prefix" 'index($0, prefix) == 1 { count++ } END { print count + 0 }' "$file")
    [ "$count" -eq 1 ] || fail "$file must contain exactly one $prefix declaration"
    pattern='^[0-9]{4}-(0[1-9]|1[0-2])-(0[1-9]|[12][0-9]|3[01])'
    if [ "$prefix" = 'Template version: ' ]; then
        pattern="$pattern"'([.][1-9][0-9]*)?'
    fi
    printf '%s\n' "$value" | grep -Eq "$pattern$" || fail "$file has an invalid version: $value"
    printf '%s\n' "$value"
}

check_symlink() {
    path=$1
    mode=$(git ls-files -s -- "$path" | awk 'NR == 1 { print $1 }')
    [ "$mode" = "120000" ] || fail "$path must be tracked as a Git symlink"
    [ "$(git show ":$path")" = "AGENTS.md" ] || fail "$path must target the colocated AGENTS.md"
    git diff --quiet -- "$path" || fail "$path differs from its tracked symlink target"
    [ -f "$path" ] || fail "$path is a broken symlink"
}

check_local_links() {
    document=$1
    directory=${document%/*}
    awk '
        {
            remaining = $0
            while (match(remaining, /\]\([^)]*\)/)) {
                target = substr(remaining, RSTART + 2, RLENGTH - 3)
                remaining = substr(remaining, RSTART + RLENGTH)
                if (target ~ /^[[:alpha:]][[:alnum:]+.-]*:/ || target ~ /^#/) continue
                sub(/#.*/, "", target)
                if (target != "") print target
            }
        }
    ' "$document" | while IFS= read -r target
    do
        [ -f "$directory/$target" ] || fail "$document has a missing local link target: $target"
    done
}

# Each ontology clause links a source before listing its sections or functions.
check_ontology_references() {
    awk -F ";" '
        {
            for (i = 1; i <= NF; i++) {
                if (!match($i, /\]\([^)]+\),? (sections|functions) `/)) continue
                source = substr($i, RSTART + 2, RLENGTH - 2)
                sub(/[)#].*/, "", source)
                count = split($i, fields, "`")
                for (j = 2; j <= count; j += 2)
                    print "docs/" source "\t" fields[j]
            }
        }
    ' docs/ontology.md | while IFS="$(printf '\t')" read -r source symbol
    do
        case "$source" in
            *.sh) grep -Fxq "$symbol() {" "$source" || fail "missing ontology function in $source: $symbol" ;;
            *.md) sed -n 's/^##* //p' "$source" | grep -Fxq "$symbol" || fail "missing ontology heading in $source: $symbol" ;;
        esac
    done
}

repository_files=$(
    {
        git ls-files
        git ls-files --others --exclude-standard
    } | sort -u
)

for path in \
    AGENTS.md \
    README.md \
    docs/AGENTS.md \
    docs/ontology.md \
    docs/ontology-guide.md \
    docs/design-system-guide.md \
    docs/template-migrations.md \
    docs/postmortem/AGENTS.md \
    docs/postmortem/README.md \
    docs/postsuccess/AGENTS.md \
    docs/postsuccess/README.md \
    presets/python-web-app.md \
    scripts/validate-template.sh
do
    require_file "$path"
done

for path in \
    CLAUDE.md \
    GEMINI.md \
    docs/CLAUDE.md \
    docs/GEMINI.md \
    docs/postmortem/CLAUDE.md \
    docs/postmortem/GEMINI.md \
    docs/postsuccess/CLAUDE.md \
    docs/postsuccess/GEMINI.md
do
    check_symlink "$path"
done

template_version=$(version_value AGENTS.md 'Template version: ')
awk -v version="$template_version" 'BEGIN { exit !(version > "2026-12-12") }' || fail "template version must be at least 2026-12-12.1"
preset_version=$(version_value presets/python-web-app.md 'Preset version: ')

[ "$(sed -n '1p' presets/python-web-app.md)" = "# Preset: python-web-app" ] || fail "preset heading must match presets/python-web-app.md"
marker_state=$(awk '
    index($0, "<!-- BEGIN PRESET python-web-app ") == 1 {
        begin_count++
        begin_line = NR
        in_block = 1
        next
    }
    $0 == "<!-- END PRESET python-web-app -->" {
        end_count++
        end_line = NR
        in_block = 0
        next
    }
    index($0, "<!-- END PRESET python-web-app") == 1 { malformed_count++ }
    in_block && $0 ~ /^- / { rule_count++ }
    END {
        if (malformed_count != 0) print "malformed marker"
        else if (begin_count != 1 || end_count != 1) print "marker count"
        else if (begin_line >= end_line) print "marker order"
        else if (rule_count == 0) print "empty block"
        else print "ok"
    }
' presets/python-web-app.md)
[ "$marker_state" = "ok" ] || fail "python-web-app preset has invalid $marker_state"
grep -Fq "<!-- BEGIN PRESET python-web-app v$preset_version -->" presets/python-web-app.md || fail "preset marker version must match Preset version"

flat_artifact_error=$(printf '%s\n' "$repository_files" | awk -F/ '
    $1 == "docs" && $2 ~ /^(features|prompts|bugfixes|reviews)$/ && $NF ~ /^(PLANNED|IN-PROGRESS|EXECUTED|OBSOLETE)-.*\.md$/ { print }
')
[ -z "$flat_artifact_error" ] || fail "agent artifact must use docs/agents/: $flat_artifact_error"

if printf '%s\n' "$repository_files" | grep -Eq '^postmortem/'; then
    fail "template source still contains the legacy postmortem/ layout"
fi

artifact_error=$(printf '%s\n' "$repository_files" | awk -F/ '
    $1 == "docs" && $2 == "agents" {
        if (NF != 4) { print; next }
        if ($3 !~ /^(features|prompts|bugfixes|reviews)$/) { print; next }
        if ($NF ~ /^(AGENTS|CLAUDE|GEMINI)\.md$/) { next }
        if ($NF !~ /^(PLANNED|IN-PROGRESS|EXECUTED|OBSOLETE)-.*\.md$/) { print }
    }
')
[ -z "$artifact_error" ] || fail "invalid docs/agents artifact path: $artifact_error"

for path in docs/agents/features/ docs/agents/prompts/ docs/agents/bugfixes/ docs/agents/reviews/
do
    grep -Fq "$path" AGENTS.md || fail "AGENTS.md is missing canonical artifact path $path"
    grep -Fq "$path" README.md || fail "README.md is missing canonical artifact path $path"
    grep -Fq "$path" docs/AGENTS.md || fail "docs/AGENTS.md is missing canonical artifact path $path"
done

grep -Fq 'The `docs/postmortem/` subtree is explicitly delegated to `docs/postmortem/AGENTS.md`' docs/AGENTS.md || fail "docs/AGENTS.md must explicitly delegate the postmortem subtree"
grep -Fq 'The `docs/postsuccess/` subtree is likewise explicitly delegated to `docs/postsuccess/AGENTS.md`' docs/AGENTS.md || fail "docs/AGENTS.md must explicitly delegate the postsuccess subtree"
grep -Fq 'Follow `docs/postsuccess/AGENTS.md` if installed' AGENTS.md || fail "AGENTS.md must reference the postsuccess workflow"
grep -Fq 'copy `docs/postsuccess/README.md` and `docs/postsuccess/AGENTS.md` into the project' README.md || fail "README.md must document installation of the postsuccess workflow"
grep -Fxq '## 2026-12-28: Postsuccess Records' docs/template-migrations.md || fail "postsuccess migration entry is missing"
grep -Fxq '### Delegated runs' AGENTS.md || fail "AGENTS.md must define delegated-run rules"
for rule in \
    '1. **Understand before acting.** Before editing, delegating, or reporting success, confirm' \
    'look up each fact the work depends on' \
    'or rests on a fact that proved wrong in a way that would change the result' \
    'the parent states that the run is delegated' \
    'Choose criteria that would fail if you had misread the request' \
    'A subagent does these only when its assignment names them' \
    'takes only questions that need the user' \
    'the subagent checks that the assignment serves that request and outcome' \
    'if either is missing, the subagent treats it as not granted' \
    'assign one writer per file, or isolate writers in separate worktrees' \
    'report is a claim, not verification'
do
    grep -Fq -- "$rule" AGENTS.md || fail "AGENTS.md is missing understanding or delegation rule: $rule"
done
grep -Fq 'A subagent reports the artifact and documentation updates required here to its parent' docs/AGENTS.md || fail "docs/AGENTS.md must limit artifact updates by subagents"
grep -Fxq '## 2026-12-28.1: Understanding First and Delegated Runs' docs/template-migrations.md || fail "understanding and delegation migration entry is missing"
grep -Fq '## 2026-07-10: Optional Postmortem Relocation' docs/template-migrations.md || fail "postmortem migration entry is missing"
grep -Fq '## 2026-07-10: Section 11 Cleanup' docs/template-migrations.md || fail "section 11 migration entry is missing"
grep -Fq '## 2026-08-28: Git Author Identity and Instruction Cleanup' docs/template-migrations.md || fail "git author identity migration entry is missing"
grep -Fxq '## 2026-12-12.1: Ontology and Design-System Guides' docs/template-migrations.md || fail "ontology and design-system migration entry is missing"

for document in docs/ontology.md docs/ontology-guide.md docs/design-system-guide.md docs/postsuccess/AGENTS.md docs/postsuccess/README.md
do
    check_local_links "$document"
done

check_ontology_references

for guide in docs/ontology-guide.md docs/design-system-guide.md
do
    grep -Fq "$guide" AGENTS.md || fail "AGENTS.md must reference $guide"
    grep -Fq "$guide" README.md || fail "README.md must document installation of $guide"
done

grep -Fq '### Design system and UI consistency' AGENTS.md || fail "AGENTS.md must define inherited design-system rules"
grep -Fq 'Their supporting guides also live outside `docs/agents/`' docs/AGENTS.md || fail "project maps and guides must stay outside the artifact schema"

grep -Fq 'A configured Git author name may be used where project documentation requires attribution.' AGENTS.md || fail "AGENTS.md must allow configured Git author names for documentation attribution"
grep -Fq 'Before editing a target file, read the instruction chain from the project root through its directory' AGENTS.md || fail "AGENTS.md must require target-path instruction discovery"
grep -Fq 'In every installed project, before declaring a branch ready' AGENTS.md || fail "branch readiness guidance must explicitly apply to every installed project"
grep -Fq 'When writing a pull-request body, use real line breaks and verify the rendered result; never submit literal escape sequences such as `\n`.' AGENTS.md || fail "pull-request bodies must forbid literal newline escapes"

for duplicate_rule in \
    'Reusable rules and design guidance belong at the highest applicable `AGENTS.md`' \
    'Keep `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md` aligned at the root and in subfolders' \
    'Agent work artifacts under `docs/agents/` use the `STATUS-summary.md`'
do
    if grep -Fq "$duplicate_rule" AGENTS.md; then
        fail "section 10 repeats reusable guidance: $duplicate_rule"
    fi
done

grep -Fq 'Author: <git-user-name>' docs/AGENTS.md || fail "artifact header must use the configured Git author name"
grep -Fq 'Set it to the non-empty output of `git config user.name` in the repository.' docs/AGENTS.md || fail "artifact author instructions must name git config user.name as the source"
grep -Fq 'If that value is unset, ask the user; do not infer a name or hosting-account handle.' docs/AGENTS.md || fail "artifact author instructions must not invent a missing identity"
grep -Fq 'Propose deletion of `obsolete` artifacts' docs/AGENTS.md || fail "obsolete artifact deletion must be proposal-only"
if grep -Fq 'Delete `obsolete` artifacts' docs/AGENTS.md; then
    fail "obsolete artifact deletion must not be automatic"
fi

grep -Fq 'Set `Author` to the non-empty output of `git config user.name`' README.md || fail "README.md must document the artifact author source"

if grep -Fq 'pinned local runtime manager for project commands: `.venv` for Python, Volta for Node/npm when configured.' AGENTS.md; then
    fail "legacy runtime guidance must not remain in section 11"
fi
if grep -Fq 'When changing this template, update `Template version` in `AGENTS.md` to the change date.' AGENTS.md; then
    fail "template maintenance guidance must not remain in section 11"
fi

git diff --check
git diff --cached --check

printf 'Template validation passed (template %s, python-web-app preset %s).\n' "$template_version" "$preset_version"
