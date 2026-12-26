#!/usr/bin/env python3
"""PreToolUse hook: ask before Bash runs a git or gh command that changes state.

Read-only commands pass silently. Unknown subcommands and aliases ask too. This
guards against mistakes, not deliberate evasion: git started from inside another
program or script is not seen.
"""

import json
import os
import re
import shlex
import sys

READ_ONLY = set(
    "archive blame cat-file check-attr check-ignore cherry count-objects describe diff "
    "diff-files diff-index diff-tree for-each-ref grep help log ls-files ls-remote "
    "ls-tree merge-base name-rev range-diff rev-list rev-parse shortlog show "
    "show-branch show-ref status var verify-commit verify-tag version whatchanged".split()
)
# Subcommands that are read-only only with one of these first arguments ("" is none).
READ_ONLY_ACTIONS = {
    "notes": {"", "list", "show"},
    "reflog": {"", "show", "exists"},
    "remote": {"", "-v", "--verbose", "show", "get-url"},
    "stash": {"list", "show"},
    "submodule": {"", "status", "summary"},
    "worktree": {"list"},
}
GH_READ_ONLY = {"checks", "diff", "list", "status", "view", "watch"}
# Options that send data or change the method, and ones that print the token.
GH_API_WRITE = re.compile(r"-[a-zA-Z]*[XfF]|--(method|field|raw-field|input)\b")
GH_SHOW_TOKEN = re.compile(r"-[a-z]*t|--show-token\b")
LIST_OPTION = re.compile(
    r"-[alrvi]+|-n\d*|--(all|remotes|verbose|show-current|sort|format|column|color|"
    r"no-color|ignore-case|list|(no-)?contains|(no-)?merged|points-at)(=.*)?"
)
LIST_FILTER = re.compile(r"-l|--(list|(no-)?contains|(no-)?merged|points-at)(=.*)?")
CONFIG_READ = {"get", "list", "-l", "--list", "--get", "--get-all", "--get-regexp"}

GIT_OPTIONS_WITH_VALUE = {"-C", "-c", "--git-dir", "--work-tree", "--namespace"}
KEYWORDS = {"if", "then", "elif", "else", "while", "until", "do", "!", "{"}
WRAPPERS = {"command", "env", "exec", "nice", "nohup", "sudo", "time", "timeout", "xargs"}
SHELLS = {"bash", "dash", "eval", "sh", "zsh"}
HEREDOC = re.compile(r"([^\n]*)<<-?[ \t]*(['\"]?)(\w+)\2([^\n]*)\n(.*?)^[ \t]*\3[ \t]*$", re.S | re.M)


def git_is_read_only(args):
    while args and args[0].startswith("-"):
        args = args[2:] if args[0] in GIT_OPTIONS_WITH_VALUE else args[1:]
    if not args:
        return True
    sub, rest = args[0], args[1:]
    if sub in READ_ONLY:
        return True
    if sub in READ_ONLY_ACTIONS:
        return (rest[0] if rest else "") in READ_ONLY_ACTIONS[sub]
    if sub == "config":
        rest = [a for a in rest if a not in {"--global", "--local", "--system"}]
        # "git config <name>" with nothing else prints the value.
        return bool(rest) and (rest[0] in CONFIG_READ or (len(rest) == 1 and "." in rest[0]))
    if sub in {"branch", "tag"}:
        options = [a for a in rest if a.startswith("-")]
        filtered = any(LIST_FILTER.fullmatch(a) for a in options)
        return all(LIST_OPTION.fullmatch(a) for a in options) and (
            filtered or len(options) == len(rest)
        )
    return False


def gh_is_read_only(args):
    args = list(args)
    for i, arg in enumerate(args):
        if arg in {"-R", "--repo"}:  # Its value could be mistaken for the action.
            del args[i : i + 2]
            break
    words = [a for a in args if not a.startswith("-")]
    if words[:1] == ["api"]:
        return not any(GH_API_WRITE.match(a) for a in args)
    if words[:2] == ["auth", "status"]:
        return not any(GH_SHOW_TOKEN.match(a) for a in args)
    return not words or words[0] in {"search", "status"} or bool(GH_READ_ONLY & set(words[1:2]))


def tokenize(command):
    lexer = shlex.shlex(command, posix=True, punctuation_chars=";&|()\n")
    lexer.whitespace = " \t\r"
    lexer.whitespace_split = True
    lexer.commenters = ""
    return list(lexer)


def find_change(command):
    """Return the first state-changing git or gh command, or None."""
    nested = []

    def drop_heredoc(match):
        if SHELLS & set(match[1].split()):
            nested.append(match[5])
        return match[1] + match[4]

    command = HEREDOC.sub(drop_heredoc, command).replace("\\\n", " ")
    # Whole-line comments may hold unbalanced quotes.
    command = re.sub(r"^[ \t]*#.*$", "", command, flags=re.M)
    nested += re.findall(r"\$\(([^()]*)\)", command) + re.findall(r"`([^`]*)`", command)

    segments = [[]]
    for token in tokenize(command):
        if token and set(token) <= set(";&|()\n"):
            segments.append([])
        else:
            segments[-1].append(token)

    for words in segments:
        starts = [i + 1 for i, w in enumerate(words) if w in {"-exec", "-execdir"}]
        i = 0
        while i < len(words) and (words[i] in KEYWORDS or re.match(r"\w+=", words[i])):
            i += 1
        if words[i : i + 2] == ["command", "-v"]:
            continue
        if i < len(words) and os.path.basename(words[i]) in WRAPPERS:
            names = {"git", "gh"} | SHELLS
            i = next((j for j in range(i, len(words)) if os.path.basename(words[j]) in names), i)
        for start in [i, *starts]:
            if start >= len(words):
                continue
            name, args = os.path.basename(words[start]), words[start + 1 :]
            if name in SHELLS:
                nested += [" ".join(args)] if name == "eval" else [a for a in args if " " in a]
            elif name == "git" and not git_is_read_only(args):
                return " ".join(["git", *args])
            elif name == "gh" and not gh_is_read_only(args):
                return " ".join(["gh", *args])

    return next((found for n in nested if (found := find_change(n))), None)


def main():
    command = json.load(sys.stdin)["tool_input"]["command"]
    try:
        found = find_change(command)
    except ValueError:  # Unbalanced quotes: ask if git or gh is mentioned at all.
        found = "unparsed command" if re.search(r"\b(git|gh)\b", command) else None
    if found:
        print(json.dumps({"hookSpecificOutput": {
            "hookEventName": "PreToolUse",
            "permissionDecision": "ask",
            "permissionDecisionReason": f"Changes git state: {found[:200]}",
        }}))


main()
