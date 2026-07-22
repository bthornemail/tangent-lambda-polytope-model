---
omino-centroid: "0x00"
omino-azimuth: "0 deg"
geometric-stratum: "Layer 0.5: GEOMETRIC_SUBSTRATE"
repository: "tangent-lambda-polytope-model"
substrate-root: "./.omi/"
substrate-layout: "flat"
substrate-targets:
  rules: "./.omi/rules.o"
  facts: "./.omi/facts.o"
  closures: "./.omi/closures.o"
  combinators: "./.omi/combinators.o"
  constructs: "./.omi/constructs.o"
  configurations: "./.omi/configurations.o"
  modules: "./.omi/modules.o"
---
# Tangent Lambda Polytope Model

This repository isolates the Layer 0.5 geometric substrate between the raw
16-bit word footprint and the dynamic processing wire.

The visible workspace is reserved for human-scannable Markdown documents with
front-matter bindings. Machine-readable declarations, definitions, and local
binary substrates live flat inside `./.omi/` with no internal nesting.

## Boundary

The model holds pure polyhedral geometry only:

1. Tangent Tetrahedron -> User Space -> Graph
2. Regular Tetrahedron -> Local Space -> Bi-Graph
3. Stellated Tetrahedron -> Remote Space -> Multigraph
4. Triakis Tetrahedron -> Net Space -> Hypergraph

All coordinate claims remain bounded to declared local incidence surfaces:
`4320`, `4320^2`, and `4320^4`, resolved relative to the fixed OMINO Centroid.
