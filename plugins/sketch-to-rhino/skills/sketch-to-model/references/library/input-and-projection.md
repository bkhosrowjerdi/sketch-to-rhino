# Input and projection

## Before constructing geometry

1. Inventory each view separately: object IDs/layer or image, role (floor plan, roof plan, elevation, section, parallel axonometric, perspective, unknown), datum, viewing direction, cut line if any, and measured reference with units. Use labels and curve geometry as evidence; placement on a sheet alone does not establish the view's orientation.
2. Identify strokes by role: outer boundary, wall pair, opening, roof ridge/eave, circulation, terrain, section mark, dimension, hatch, hidden edge, guide, vegetation or figure. Explain uncertain roles. Do not extrude every line. Hatch density is not material thickness; a silhouette does not establish a complete floor plan.
3. For imported curves inspect plane, endpoints, extents, self-intersections, closure and duplicate strokes. Inspect a copy on a work layer. Keep deliberately open door gaps and loose source strokes. Never close a gap solely because joining makes extrusion easier. Record any repair and its maximum displacement.
4. For an orthographic view derive uniform scale from one known distance in that view. If drawing length is d and real length is D, scale is D/d after unit conversion. Reject zero-length references. Independent sketches may each need their own scale. A raster's pixels and a document's declared units are not proof of architectural scale.
5. Distinguish parallel projection from perspective using parallel edge families, convergence and labels. Perspective lengths at different depths cannot share a single pixels-to-meters factor. Record camera hypothesis, target, up direction and projection type; request another view or a dimension if depth materially affects the next stage. A single elevation leaves depth and the back of the building underdetermined.

## Preparing images without losing evidence

Retain the original. On a derived analysis image crop empty margins, retain aspect ratio, and keep dimensions/labels available separately. Record crop, uniform resize, any rotation and their inverses so points can map back to the source. Never stretch width and height independently to improve apparent agreement. Do not mirror an asymmetric building; roof pitch, entrance side and handedness matter. Preserve fine opening strokes when adjusting contrast. Pixel colors in a research dataset are not architectural semantics in an arbitrary user image.

Black background/white strokes is a Sketch2Model backend convention, not a requirement for this Rhino workflow. Do not invert user drawings unless a specific supported backend needs it.

## Minimum interpretation to communicate

State the likely form and spatial relationship in one or two sentences. Separate observed dimensions/lines from proposed depth, wall thickness or unseen rooms. Ask only about missing decisions that would materially change the model and keep working with a documented provisional choice. With no reference size, build a labeled proportional concept. If the deliverable requires verified real dimensions, leave those measurements open pending a reference.

Basis: Melendez sections 1.3, 4.3, 5.4 and 8.1 (see page mapping in sources.json); Sketch2Model's view-aware input contract; Petingo crop and camera utilities. The non-destructive transforms and stroke-role procedure are our adaptation.
