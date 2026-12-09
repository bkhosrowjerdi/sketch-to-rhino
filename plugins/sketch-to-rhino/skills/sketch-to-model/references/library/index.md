# Installed interpretation library

Purpose: turn sketch evidence into editable Rhino geometry and check it against that evidence. This library is an authored adaptation of the sources catalogued in [sources](sources.json), not trained model weights or a neural reconstruction engine. It works without fetching the original resources; Rhino MCP is still required for document access and geometry operations.

| Situation / stage | Read and apply |
| --- | --- |
| Any sketch, raster or curves; unknown view or scale | [Input and projection](input-and-projection.md) |
| An attached photo or image supplies a drawing missing from Rhino | [Photo to linework](photo-to-linework.md) |
| Two or more views; uncertainty about matching parts | [Multi-view constraints](multiview-constraints.md) |
| Creating or revising native geometry | [Editable construction](editable-construction.md) |
| After massing, and before final save | [Verification](verification.md) |
| Requests for pretrained reconstruction or dataset generation | [Research limits](research-limits.md) |
| Recording actual evidence and results | [Report fields](report-template.json) |
| Checking interpretation behavior on examples | [Acceptance cases](acceptance-cases.json) |

Priority: explicit user intent and known dimensions; consistent geometric evidence; labeled reversible assumptions. A familiar roof family is a hypothesis, never permission to replace a user's unusual form. If important evidence conflicts, ask up to three targeted questions without blocking concept work. Use a documented provisional choice for the affected geometry and revise it if a reply arrives.

Sources explain general principles. Every numeric tolerance, workflow rule, case and Rhino adaptation here is our implementation choice unless explicitly attributed. No claim of improved reconstruction accuracy has been experimentally established for this release.
