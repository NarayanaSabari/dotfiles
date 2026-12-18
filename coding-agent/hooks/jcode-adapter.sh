#!/usr/bin/env bash
# jcode pre_tool adapter: run a Claude-style PreToolUse guard under jcode.
#
# jcode passes the raw tool input on stdin and the tool name in
# JCODE_HOOK_TOOL_NAME. The guards expect Claude's envelope:
# {"tool_name", "cwd", "tool_input"}. jcode's edit tool sends an `edits`
# array, so its new_string values are joined into tool_input.new_string for
# the content checks. Exit codes pass through (2 = block).
set -u
guard="$(dirname "$0")/$1"
input=$(cat)
printf '%s' "$input" | jq -c \
  --arg tool "${JCODE_HOOK_TOOL_NAME:-}" \
  --arg cwd "${JCODE_HOOK_CWD:-$PWD}" \
  '{tool_name: $tool, cwd: $cwd,
    tool_input: (if (.edits | type) == "array"
                 then . + {new_string: ([.edits[].new_string // empty] | join("\n"))}
                 else . end)}' \
  | "$guard"
