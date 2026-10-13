# Fritz / Viktor Parity — Working Clone

> **PRELIMINARY** — see [fritz-coworker plan](https://github.com/sandraschi/mcp-central-docs/blob/main/projects/fritz-coworker/README.md)

## Role

`fritz-test-work` is the **working directory** during Fritz's contribution workflow.

When `fritz_contribute` or the contribution YAML runs `github_create_branch` + edits, this repo (or a fresh clone here) holds in-progress changes **before** push to origin.

## Pairing

| Repo | Role |
|------|------|
| `fritz-test` | Canonical bug target (upstream) |
| `fritz-test-work` | Local working copy for branch edits |
| `fritz-pipeline-test` | Automated pipeline test target |

## Viktor analog

Viktor clones repos in its cloud computer. Fritz uses local `D:\Dev\repos\*-work` sandboxes — same pattern, owned infra.

## Notes

- Keep `.git` remotes aligned with `fritz-test` when testing manually
- Do not commit secrets or `.env` to this sandbox
