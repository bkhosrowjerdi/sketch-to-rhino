# Research transfer and boundaries

| Source | What was inspected | Transfer into this plugin | What this release does not run |
| --- | --- | --- | --- |
| Frank Melendez, Drawing from the Model (2019) | Relevant projection, units, curves, solids/surfaces, line extraction and parameter sections; selected diagrams | Distinguish drawing roles; map planes; pick editable constructions; check drawings regenerated from the model | A trained inverse-sketch model; the book is an educational CAD reference |
| Petingo/Architectural-Sketch-To-3D | README, crop/preprocessing and Grasshopper camera utilities | Preserve proportions and view mapping; use roof families as tentative hypotheses | Its demo, learned mesh generation, voxel pipeline or PolyFit |
| CDInstitute/Building-Dataset-Generator | README, annotation.py, dataset_config.py, cameramanager.py, overlap_control.py | Pair inputs with model/view metadata; vary dimensions/viewpoints in test cases; inspect geometric conflicts | Blender dataset generation, source scripts, textures or automatic collision deletion |
| bennyguo/sketch2model | README and repository license/structure | Treat camera/view as part of reconstruction; distinguish predicted from provided view; do not confuse a visible fit with a full reconstruction | PyTorch/SoftRas, pretrained weights or inference; listed pretrained object categories do not include buildings |

All transfers are authored workflow adaptations, not measured reproductions of the research results. The three repositories are related research references, not three independent confirmations of this plugin's accuracy. Synthetic training/evaluation examples and genuine independent human sketches must be reported separately.

The dataset generator's numeric size defaults are sampling settings, not building regulations or recommended dimensions for this project. Its center-distance shortcut and destructive overlap cleanup are not used here. Petingo's crop colors describe its generated images, not a general line classifier.

No upstream implementation, model weights, training dataset, full book text or book illustrations are redistributed in this package. At review time no license was detected for the Petingo and CDInstitute repository roots; Sketch2Model declares MIT. This release only includes our own concise notes, source locators and authored test scenarios. Consult upstream permissions/dependency licenses separately before incorporating their code or assets in a later backend. A future learned backend needs a separate implementation, architectural training-domain assessment, install plan and evaluation; these notes alone do not provide it.

See [source versions and precise locators](sources.json). No internet or original PDF is required to read this installed library. These notes cannot substitute for a user's scale, missing section or design decision.
