# Contributing

Issues and pull requests are welcome. Keep changes small and say what they fix.

## Run the tests

```
bash tests/run.sh          # ui-check and hook tests
bash tests/check-links.sh  # relative links in the docs point at files that exist
shellcheck plugin/skills/impeccable-roblox/scripts/*.sh tests/*.sh
claude plugin validate ./plugin
claude plugin validate .
```

CI runs the tests on Linux, macOS and Windows (Git Bash). Scripts use bash, awk, grep and sed only,
and must run on macOS's bash 3.2: no `mapfile`, no associative arrays, no `jq` or Python.

## Run the evals

```
claude plugin eval . --scaffold --allow-tools Bash Write Edit --runs 1
```

On Windows, replace `--allow-tools Bash Write Edit` with `--allow-tools Write Edit`.

Run the evals for any change to `SKILL.md`, a reference file or the reviewer agent.

## Roblox facts need a source

Every Roblox API fact in the skill (a property, an enum, a limit, how a service behaves) must come
from [Roblox Creator Docs](https://create.roblox.com/docs). Name the page in the pull request. If you
cannot check a fact, mark it unverified in the text instead of stating it.

## Writing

Plain, direct English. No marketing words. Keep the skill generic: it serves any Roblox game, so do
not name a specific game, its terms or its players.

## License

By contributing you agree that your contribution is licensed under the Apache License 2.0
(see `LICENSE`).
