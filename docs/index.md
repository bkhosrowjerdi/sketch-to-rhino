---
title: Sketch to Rhino
---

![Sketch to Rhino mark](assets/icon.png){: width="64" height="64" }

# Sketch to Rhino

Turn a sketch photo or a set of architectural drawings into an editable concept model in Rhino. Keep the traced curves on their own layers so you can revisit the drawing as the design changes.

<p><a id="open-install-guide" href="install.txt" style="display:inline-block;padding:.65rem 1rem;border-radius:.375rem;background:#075d67;color:#fff;font-weight:600">Open the Codex installation guide</a></p>

## Install in Codex

In **Codex Desktop**, open a local chat, copy the message below, and paste it into the chat. Codex will add the GitHub marketplace and install Sketch to Rhino.

<label for="codex-install-message">Message to paste into Codex</label>
<textarea id="codex-install-message" readonly rows="3" style="display:block;width:100%;box-sizing:border-box;margin:.35rem 0 .6rem">Install Sketch to Rhino in Codex. Read and follow the installation instructions at https://bkhosrowjerdi.github.io/sketch-to-rhino/install.txt</textarea>
<button type="button" id="copy-codex-install" hidden>Copy for Codex</button>
<span id="copy-codex-status" role="status"></span>
<script src="assets/copy-install.js" defer></script>

Windows and Rhino 8 are required for the modeling workflow. If the Rhino connection needs setup, use [McNeel’s Codex guide](https://mcneel.github.io/RhinoAI/docs/getting-started/codex/).

## From sketch to model

1. Attach a sketch photo or select the existing 2D curves in Rhino. Provide one known dimension if you need the model at a particular scale.
2. Review the interpretation of the drawings. With a single view, depth and hidden details may need to be estimated.
3. Create the concept in Rhino and compare the result with the reference views. The completed workflow can save a `.3dm` model and a report of the assumptions and checks.

Start a new local Codex chat after installation. With a Rhino document open, ask “Use Sketch to Rhino to check the Rhino connection and tell me which curves are selected.” Then attach a sketch or select drawing curves and ask for a concept model.

Developed by [Behrooz Khosrowjerdi](https://github.com/bkhosrowjerdi). [Get support](support.html).
