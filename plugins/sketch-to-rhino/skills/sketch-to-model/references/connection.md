# Connection recovery

For authorized first-run installation or setup, follow [automatic setup](automatic-setup.md). It uses the bundled Windows/Rhino 8 helper to detect and install the official package, then verifies actual MCP access separately. For a connection-only request, diagnose without installing.

- No Rhino tools in Codex: install and enable McNeel's `Rhino-MCP-Platform` for Rhino 8 and register the local Router using the command and arguments printed by `MCPConnect`. Restart Codex as indicated by the official guide.
- Tools available but no session: open Rhino and the source document, run `MCPStart` to check the server and try the read-only context call again.
- Session responds with no selected lines: if an image supplies the drawing, follow [photo to linework](library/photo-to-linework.md). Otherwise ask the user to select a view's curves or identify its layer.
- More than one document or session: match the user-specified filename and selection before any write.

Do not install dependencies or change persistent configuration merely because the user requested a connection check.

[McNeel's Codex setup instructions](https://mcneel.github.io/RhinoAI/docs/getting-started/codex/)
