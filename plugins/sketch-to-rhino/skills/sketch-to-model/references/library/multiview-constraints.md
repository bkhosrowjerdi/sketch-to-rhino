# Multi-view constraints

## Map drawing coordinates into one building

Use a right-handed building frame: X width, Y depth, Z up, unless the project establishes another convention. A front elevation can map to XZ and a plan to XY; a section maps onto its actual cut plane. Record each mapping's origin, basis directions, scale and any reflection needed because of the viewing side. Source sheet offsets never become spacing between 3D building parts. Preserve site position and orientation through an explicit building-to-site transform. Do not assume world +Y is project north without evidence.

Use shared anchors to associate views: corner, entrance center, floor datum, ridge, stair landing. Match each by semantic role as well as location. For every major parameter record value, units, source view/object and status (observed, user-confirmed, assumed or conflicting). Derived values name their dependencies. Do not fit a model by adjusting each view's scale until all discrepancies disappear.

## What each view constrains

| View | Useful evidence | Not established on its own |
| --- | --- | --- |
| Floor plan | Room adjacency, walls, openings at cut, footprint | Roof ridge, total height |
| Roof plan | Roof outline, valleys/ridges, overhang | Internal partitions |
| Elevation | Widths, facade openings, eaves/ridge heights | Depth, hidden rear spaces |
| Section | Floor levels, roof profile, thickness if drawn, internal connections | Everything outside its cut plane |
| Site | Placement, access, orientation and terrain when indicated | Floor-plan topology |
| Perspective / axonometric | Overall massing and visible relationships | Complete dimensions or hidden interiors |

## Conflicts and ambiguity

Check matching widths, levels, ridge direction, openings and circulation before details. If a dimension conflicts with an approximate stroke, keep the dimension and record the adjustment. If two explicit dimensions disagree, list both, ask which controls, and use the better-supported value provisionally for the concept without averaging. If view direction is unknown, do not silently mirror openings. Ask about a line that might be a ramp or roof when its role affects levels or access, then continue with a reversible hypothesis. Never report an inferred connection as observed.

Example: plan 6 x 4 m, gable front width 6 m, eaves 2.7 m, ridge 4.1 m. The ridge runs along the 4 m depth. Front and section drawings placed to the right on the sheet belong to the same building. A 3.2 m eave in another labeled view conflicts with 2.7 m. Ask which governs and use the value supported by the clearest drawing for the provisional roof.

Basis: Melendez 8.1 and 8.4; camera/annotation ideas from the two dataset repositories. Parameter provenance, conflict priority and the example are our adaptation.
