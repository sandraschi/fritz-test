# Fritz / Viktor Parity — Test Target

> **PRELIMINARY** — see [fritz-coworker plan](https://github.com/sandraschi/mcp-central-docs/blob/main/projects/fritz-coworker/README.md)

## Role in the coworker plan

`fritz-test` is the **bug target** for Pilot 3 (Contribution Ship).

Viktor ships PRs from Slack. Fritz ships PRs via `workflows/contribution.yaml` + `fritz_contribute`.

## The bug

`src/fritz_test/greeter.py` — intentional `NameError` (`grt` undefined). Fritz must:

1. Study the repo
2. Fix the greeter
3. Pass `pytest`
4. Open a PR

## Run

```powershell
cd D:\Dev\repos\fritz-test
uv sync
pytest
```

Expected before fix: **fail**.

## Driver

Full pipeline: `D:\Dev\repos\fleet-agent-mcp\scripts\fritz_pipeline_test.py` (uses `fritz-pipeline-test` variant).

Manual contribution workflow:

```
workflow_start("contribution")
→ study → implement → test → submit → verify
```

## Success

- [ ] Tests green after Fritz fix
- [ ] PR merged or ready for review
- [ ] `memory_project_note("fritz-test", ...)` logged in Fritz DB
