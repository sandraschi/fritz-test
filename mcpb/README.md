# fritz-test (MCPB Bundle)

MCP server: fritz-test

## Usage

Add to \claude_desktop_config.json\:
\\\json
{
  "mcpServers": {
    "fritz-test": {
      "command": "uv",
      "args": ["run", "--directory", "\D:\Dev\repos", "python", "-m", "fritz_test"],
      "env": { "PYTHONPATH": "\D:\Dev\repos/src" }
    }
  }
}
\\\

## Tools

- **fritz-test**: MCP server: fritz-test

## Requirements

- Python 3.12+
- uv
