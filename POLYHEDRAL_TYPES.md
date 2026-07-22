---
omino-centroid: "0x00"
omino-azimuth: "0 deg"
geometric-stratum: "+/-4: TYPES"
topological-centroid: "(Snub (Archimedean . Catalan))"
substrate-targets:
  declarations: "./.omi/polyhedral_domains.omi"
  definitions: "./.omi/polyhedral_vertices.imo"
  binary: "./.omi/tangent_lambda.o"
proof-targets:
  jurisdictions: "coq/PolyhedralJurisdictions.v"
  transform: "coq/TangentLambdaTransform.v"
  properties: "coq/PolyhedralProperties.v"
  vertex-properties: "coq/PolyhedralVertexProperties.v"
vertex-block-mappings:
  substrate: "./.omi/polyhedral_vertices.imo"
  balance-proof: "coq/PolyhedralVertexProperties.v"
---

# Polyhedral Types - Closed Algebraic Forms

This document contains the human-scannable definitions for the four
polyhedral jurisdictions. The mathematical invariants and type-custody rules
are processed flat inside the hidden `./.omi/` directory.

1. TangentTetrahedron -> User Space | Graph | Norm-0 Base
2. RegularTetrahedron -> Local Space | Bi-Graph | Norm-1 Base
3. StellatedTetrahedron -> Remote Space | Multigraph | Norm-2 Base
4. TriakisTetrahedron -> Net Space | Hypergraph | Norm-4 Base
