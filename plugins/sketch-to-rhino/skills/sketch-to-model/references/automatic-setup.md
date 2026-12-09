# Windows / Rhino 8 first-run setup

Use this when the user requests installation, initial setup, or repair that includes installing missing Rhino MCP. A connection-only check remains read-only. Do not treat missing MCP tools as proof that the Rhino package is absent.

## Diagnose first

1. Try the actual MCP context tools if available. A responding document means setup is unnecessary; continue normal workflow. Do not reinstall a working connection.
2. If there is no usable session, run the bundled `scripts/setup-rhino.ps1` with no switches using the local PowerShell executor. Resolve the script relative to the installed plugin root (three directories above this reference directory), never an author-machine path or a guessed cache location. The script's JSON is a package diagnosis, not a connection test.
3. If status is `rhino_missing`, check whether the user has a nonstandard Rhino 8 installation and pass its real `System` directory using `-SystemDirectory`. Do not download or license Rhino itself. `yak_missing` needs a valid Rhino installation or the manual PackageManager route. `inspection_failed` is an error, not evidence of missing installation.

## Install when needed

If `package_missing` and initial setup/install is authorized, run that same helper with `-Install` (and the same verified custom directory if used). This installs only `Rhino-MCP-Platform` from the official McNeel public Yak server. It never updates an existing package, uninstalls anything, closes Rhino, changes security policies, or edits host configuration. Installation is not a side effect of merely installing this skills package: the local agent runs this step during setup. If the host has no local executor or denies the installation, explain the actual limitation and provide the manual route.

`restart_required` means install success was verified with `yak list`, but the Rhino plugin has not yet been verified loaded. `package_installed` means only an installed package was detected. `install_failed` / `install_unverified` must not be reported as success; include the returned diagnostic and resolve it before retrying. Do not loop installation blindly.

## Activate and connect

Ask the user to save and restart Rhino if necessary; never close a document automatically. Have Rhino run `MCPStart` and `MCPConnect`. If a working native command-control tool is already available, it may run these commands against the identified instance; otherwise the user must run them. Obtain the actual Router command/args from MCPConnect, not a hard-coded port or guessed executable.

If host registration is missing, use its supported local MCP registration or a narrowly scoped configuration edit with the verified command/args. Inspect existing settings first, preserve other servers, back up any edited file, and never replace a differently configured `rhino` entry without understanding it. Do not print secrets. If the local host does not support registration, give its actual missing step rather than pretending an OpenAI web upload registers a local server. A host restart may be required.

Finally discover the reloaded Rhino tools and read an actual session: active filename, intended instance, selected-object count and layers. Only that response verifies connection. No selection is not a connection failure. Do not launch modeling during a setup-only request.

## Official basis

- [McNeel automated installation using Yak](https://mcneel.github.io/RhinoAI/docs/getting-started/connector/)
- [Yak list and install reference](https://developer.rhino3d.com/guides/yak/yak-cli-reference/)
- [MCPConnect and Codex registration](https://mcneel.github.io/RhinoAI/docs/getting-started/codex/)

Reviewed 2026-11-08. Automated package detection/installation is implemented for Windows and Rhino 8. Initial Rhino/host activation may require user steps; fully unattended end-to-end connection is not implemented.
