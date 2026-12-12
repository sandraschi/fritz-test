# fritz-test (MCPB Bundle)

MCP server: fritz-test

## Usage

Add to `claude_desktop_config.json`:
```json
{
  "mcpServers": {
    "fritz-test": {
      "command": "uv",
      "args": ["run", "--directory", "${__dirname}", "python", "-m", "fritz_test"],
      "env": { "PYTHONPATH": "${__dirname}/src" }
    }
  }
}
```

## Tools

- **fritz-test**: MCP server: fritz-test

## Requirements

- Python 3.12+
- uv
