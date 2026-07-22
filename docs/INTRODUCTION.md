---
omino-centroid: "0x00"
omino-azimuth: "0 deg"
geometric-stratum: "0: SYMBOLS"
topological-polytope: "Centroid | Origin Pivot Point"
substrate-targets:
  declarations: "../.omi/polyhedral_domains.omi"
  definitions: "../.omi/polyhedral_vertices.imo"
---

# Introduction - Standalone Geometric Authority

This document defines the first-principles grounding of Layer 0.5. The system
operates as an independent, self-hosting authority, completely decoupled from
downstream network layers, text tokenizers, or application constraints.

All spatial distance calculations and bitwise transforms evaluate branchlessly
relative to the absolute OMINO Centroid pinch point (`0x00`, `0 deg`) in
constant time `O(1)`.
