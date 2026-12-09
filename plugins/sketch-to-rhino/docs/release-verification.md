# Release verification - 0.4.1

Static checks cover the updated workflow and references, manual case definitions, and both release archives. The first live sketch run verified an editable 2D trace and named reference, rear, and detail cameras before this update. A fresh run of the updated question workflow with absent and incoming replies remains unverified.

## 0.4.0 release checks

Checks for this release cover the manifest, local references, entry point for photo-only requests, manual acceptance scenario definitions, and the contents and integrity of both ZIPs.

A live photo-to-2D-to-3D run, tracing accuracy, and host installation or reload remain unverified. The Rhino connector reported no active Rhino slot during preparation.

## Previous release

Run date: 2026-11-08. Packaging checks plus 23 PowerShell assertions with simulated Yak; real read-only package detection returned package_installed and changed=false.

- PASS: JSON parsing, manifest identity/version/schema and subtitle length.
- PASS: skill frontmatter, size, and direct links to all stage-specific guides.
- PASS: all local Markdown targets resolve inside their packaged root.
- PASS: four source records, pinned repository commits and PDF fingerprint.
- PASS: eight uniquely named manual scenarios, explicitly marked not_tested.
- PASS: original marketplace, DXF and intake reference retained; setup documentation updated.
- PASS: no book PDF/extraction, upstream scripts, weights or research assets bundled.
- PASS: ZIP CRC, entry layout, exact payload bytes and installed-reference presence (checked after packaging).

Not tested: real installation on a clean machine, host registration/reload, live Rhino conversion, per-case runtime behavior,
or accuracy improvement relative to 0.1.0. Scenarios are manual specifications, not executed tests.
