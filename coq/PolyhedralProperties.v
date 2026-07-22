(* =========================================================================
   PolyhedralProperties.v - PURE INDUCTIVE PROJECTIVE NORM PROPERTIES
   ========================================================================= *)

Require Import Coq.ZArith.ZArith.
Require Import Coq.micromega.Lia.
Require Import PolyhedralJurisdictions.

Open Scope Z_scope.

Theorem tangent_tetrahedron_norm_exact :
  jurisdiction_norm TangentTetrahedron = 0.
Proof.
  reflexivity.
Qed.

Theorem regular_tetrahedron_norm_exact :
  jurisdiction_norm RegularTetrahedron = 1.
Proof.
  reflexivity.
Qed.

Theorem stellated_tetrahedron_norm_exact :
  jurisdiction_norm StellatedTetrahedron = 2.
Proof.
  reflexivity.
Qed.

Theorem triakis_tetrahedron_norm_exact :
  jurisdiction_norm TriakisTetrahedron = 4.
Proof.
  reflexivity.
Qed.

Theorem norm_zero_identifies_tangent :
  forall j : PolyhedralJurisdiction,
    jurisdiction_norm j = 0 -> j = TangentTetrahedron.
Proof.
  intro j.
  destruct j; simpl; intro H; try lia; reflexivity.
Qed.

Theorem norm_one_identifies_regular :
  forall j : PolyhedralJurisdiction,
    jurisdiction_norm j = 1 -> j = RegularTetrahedron.
Proof.
  intro j.
  destruct j; simpl; intro H; try lia; reflexivity.
Qed.

Theorem norm_two_identifies_stellated :
  forall j : PolyhedralJurisdiction,
    jurisdiction_norm j = 2 -> j = StellatedTetrahedron.
Proof.
  intro j.
  destruct j; simpl; intro H; try lia; reflexivity.
Qed.

Theorem norm_four_identifies_triakis :
  forall j : PolyhedralJurisdiction,
    jurisdiction_norm j = 4 -> j = TriakisTetrahedron.
Proof.
  intro j.
  destruct j; simpl; intro H; try lia; reflexivity.
Qed.

Theorem projective_norms_are_exact :
  forall j : PolyhedralJurisdiction,
    (j = TangentTetrahedron /\ jurisdiction_norm j = 0) \/
    (j = RegularTetrahedron /\ jurisdiction_norm j = 1) \/
    (j = StellatedTetrahedron /\ jurisdiction_norm j = 2) \/
    (j = TriakisTetrahedron /\ jurisdiction_norm j = 4).
Proof.
  intro j.
  destruct j; simpl; tauto.
Qed.

Theorem projective_norms_are_bounded_and_discrete :
  forall j : PolyhedralJurisdiction,
    0 <= jurisdiction_norm j <= 4 /\
    (jurisdiction_norm j = 0 \/
     jurisdiction_norm j = 1 \/
     jurisdiction_norm j = 2 \/
     jurisdiction_norm j = 4).
Proof.
  intro j.
  split.
  - apply jurisdiction_norm_bounds.
  - apply jurisdiction_norm_finite_set.
Qed.
