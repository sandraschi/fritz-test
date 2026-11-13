# Fritz / Viktor Parity — Test Target

> **PRELIMINARY** — see [fritz-coworker plan](https://github.com/sandraschi/mcp-central-docs/blob/main/projects/fritz-coworker/README.md)

## Role in the coworker plan

`fritz-test` is the **bug target** for Pilot 3 (Contribution Ship).

Viktor ships PRs from Slack. Fritz ships PRs via `workflows/contribution.yaml` + `fritz_contribute`, and via the new **Stigmergic Swarm & Reconciliation (`r11n`)** autonomous worker.

## The bug

`src/fritz_test/greeter.py` — missing `add(a, b)` required by `tests/test_greeter.py`.

Reconciliation loop:
1. Observe: `TestInvariant` detects failure.
2. Claim lease: `.r11n/claim.json`.
3. Reconcile: appends `add(a, b)` definition.
4. Verify: runs test invariant; 2 passed in 0.05s.
5. Release lease.

## Driver

- Full pipeline: `D:\Dev\repos\fleet-agent-mcp\scripts\fritz_pipeline_test.py` (uses `fritz-pipeline-test` variant).
- Autonomous r11n runner:
  ```powershell
  cd D:\Dev\repos\fleet-agent-mcp
  uv run python -m fleet_agent.r11n.runner --target D:/Dev/repos/fritz-test --invariant test --argument "uv run --with pytest pytest -o pythonpath=src" --task-id pilot3-fix-greeter --worker-id fritz-reconciler-pilot3 --json
  ```

## Success

- [x] Tests green after Fritz r11n fix (2 passed)
- [ ] PR merged or ready for review
- [ ] `memory_project_note("fritz-test", ...)` logged in Fritz DB
