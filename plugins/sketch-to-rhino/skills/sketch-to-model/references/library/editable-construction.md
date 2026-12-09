# Editable construction

Start from the interpreted constraints, not a mesh template. Keep a small parameter table (width, depth, levels, eaves, ridge, opening dimensions and assumptions). Changes to a parent parameter must update dependent roof edges, openings, floors and circulation, rather than leaving disconnected objects.

## Choose the simplest faithful geometry

| Evidence | Candidate construction | Check before keeping it |
| --- | --- | --- |
| Closed planar footprint with constant height | Extrusion / capped Brep | Loop valid; cap possible; intended door gaps addressed separately |
| Pitched, folded or faceted roof | Explicit ridge/eave profiles and planar Brep faces | Ridge direction, pitch, valleys and overhangs agree across views |
| Repeated section along a path | Sweep | Section orientation and rail continuity |
| Multiple varying sections | Loft | Ordered profiles, aligned seams/directions; no invented bulges |
| Rotational profile | Revolve | Evidence of axis and rotational symmetry |
| Opening in wall | Explicit trim/Boolean or assembled wall segments | Actual void, valid result and meaningful remaining thickness |

Roof-family hints (flat, gable, hip, mansard, pyramid, butterfly) can narrow hypotheses, but preserve unusual geometry and combined roof systems. A thick sketch line is not evidence for a fillet. Prefer a small number of editable surfaces over a high-face-count faceted approximation when the shape allows it. If the evidence supports a folded crease, do not smooth it away.

Build massing, floors, roof and primary openings first. Reproject and compare before detailed frames, screens or furniture. For architectural fidelity, also model actual interior voids, connected levels, stair/ramp runs, landings and clearance; a plausible front silhouette alone is insufficient. Declare unspecified thicknesses as assumptions. Do not invent structural or regulatory compliance.

Keep source curves and unrelated objects intact. Use one dedicated output tree per version, for example `SKETCH_MODEL::v001::{Massing,Floors,Roof,Openings,Circulation,Details}`. Put work copies and comparison curves separately. Add native geometry to ModelSpace explicitly and store returned object IDs. Undo grouping is preferred. If an operation fails, inspect operands and report the missing result; do not replace a failed solid with a success claim based on appearance.

An imported research mesh can be a separately labeled reference if requested. Mesh-to-NURBS conversion alone does not recover architectural walls, roofs, openings or parameter relationships.

Basis: Melendez 5.4, 6.1, 6.4 and 10.1; roof-family examples in Petingo. The construction table, staged controls and layer convention are our Rhino workflow choices.
