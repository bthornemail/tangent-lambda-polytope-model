---
omino-centroid: "0x00"
omino-azimuth: "0 deg"
verification-bridge: "Haskell-to-Coq Equivalence Map"
source-substrate: "./.omi/tangent_lambda.o"
target-proof: "coq/TangentLambdaTransform.v"
proof-target: "make proof-strict"
---

# Equivalence Map - Haskell-to-Coq Structural Verification

This document establishes the formal, un-nested translation dictionary between
the pure next-state transform substrate and the verified Coq execution step.
It is a specification contract only; executable parsing is deferred until the
structural map is stable.

## 1. Structural Identity Theorem

For any inbound lambda token `T` and engine context state `C`, the
transformation evaluated by the substrate function is required to match the
constructive logic output of the Coq model:

```text
T(evaluateTangentLambdaBlock(C, T))
  == evaluate_tangent_lambda_block(T(C), T(T))
```

The source substrate names this transition
`evaluate-tangent-lambda-block`; the Coq target names it
`evaluate_tangent_lambda_block`.

## 2. Operation Mapping Invariants

| Substrate Token | Coq Constructive Equivalent | Verified Meaning |
|---|---|---|
| `(rem inboundLambdaToken 4320)` | `inbound_lambda_token mod ominoLocalIncidences` | Local incidence remainder |
| `(rol64 inboundLambdaToken 1)` | `z_rotl64 inbound_lambda_token 1` | Single-bit circular left barrel shift over 64 bits |
| `(ror64 activeAxisState 2)` | `z_rotr64 (activeAxisState ctx) 2` | Two-bit circular right barrel shift over 64 bits |
| `(xor leftTorque rightTorque horizon4320_4)` | `z_xor (z_xor left_torque right_torque) horizon_4320_4` | Bitwise exclusive OR reduction |
| `(xor blended 0x1D1D1D1D1D1D1D1D)` | `z_xor blended metatronPreClosure` | Metatron pre-closure rail |
| `(and nextCoordinate 0xFFFF)` | `z_and next_coordinate word16_mask` | Bounded 16-bit physical word footprint mask |

## 3. Constant Integrity Bindings

| Substrate Constant | Coq Binding | Required Value |
|---|---|---|
| `ominoLocalIncidences` | `ominoLocalIncidences` | `4320` |
| `metatronPreClosure` | `metatronPreClosure` | `2097865012304223517` (`0x1D1D1D1D1D1D1D1D`) |
| `currentWordContext` mask | `word16_mask` | `65535` (`0xFFFF`) |
| Word64 modulus | `word64_modulus` | `18446744073709551616` (`2^64`) |
| Word64 mask | `word64_mask` | `18446744073709551615` (`2^64 - 1`) |

## 4. Context Field Mapping

| Substrate Field | Coq Field | Role |
|---|---|---|
| `activeAxisState` | `activeAxisState` | High-plane meta-matrix horizon |
| `currentWordContext` | `currentWordContext` | Bounded 16-bit word footprint |
| `inboundLambdaToken` | `inbound_lambda_token` | Inbound coordinate token |

## 5. Proof-Audit Requirement

The local proof pipeline is authoritative for this standalone repository:

```text
make proof-strict
```

The target must compile both Coq modules and run `coqchk` with no axioms,
type-in-type reliance, unsafe fixpoints, or assumed positivity.
