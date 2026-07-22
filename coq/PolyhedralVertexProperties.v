(* =========================================================================
   PolyhedralVertexProperties.v - COMBINATORIAL BLOCK INCIDENCE PROOF
   ========================================================================= *)

Require Import Coq.ZArith.ZArith.
Require Import Coq.micromega.Lia.
Require Import PolyhedralJurisdictions.

Open Scope Z_scope.

(* Definition of vertex counts per polyhedral jurisdiction block. *)
Definition vertex_count (j : PolyhedralJurisdiction) : Z :=
  match j with
  | TangentTetrahedron => 4
  | RegularTetrahedron => 4
  | StellatedTetrahedron => 8
  | TriakisTetrahedron => 12
  end.

(* Combinatorial layout balance property. *)
Definition is_balanced_layout (j : PolyhedralJurisdiction) : Prop :=
  vertex_count j > 0 /\ vertex_count j mod 4 = 0.

Theorem tangent_vertex_count_exact :
  vertex_count TangentTetrahedron = 4.
Proof.
  reflexivity.
Qed.

Theorem regular_vertex_count_exact :
  vertex_count RegularTetrahedron = 4.
Proof.
  reflexivity.
Qed.

Theorem stellated_vertex_count_exact :
  vertex_count StellatedTetrahedron = 8.
Proof.
  reflexivity.
Qed.

Theorem triakis_vertex_count_exact :
  vertex_count TriakisTetrahedron = 12.
Proof.
  reflexivity.
Qed.

(* Theorem anchoring the uniform layout block invariants. *)
Theorem polyhedral_blocks_perfectly_balanced :
  forall j : PolyhedralJurisdiction,
    is_balanced_layout j.
Proof.
  intro j.
  destruct j; unfold is_balanced_layout, vertex_count; simpl; split; try lia; reflexivity.
Qed.

Theorem vertex_count_positive :
  forall j : PolyhedralJurisdiction,
    vertex_count j > 0.
Proof.
  intro j.
  pose proof (polyhedral_blocks_perfectly_balanced j) as H.
  exact (proj1 H).
Qed.

Theorem vertex_count_multiple_of_four :
  forall j : PolyhedralJurisdiction,
    vertex_count j mod 4 = 0.
Proof.
  intro j.
  destruct j; unfold vertex_count; simpl; reflexivity.
Qed.

(* Tangent and Regular intentionally share count 4; all other count classes are unique. *)
Theorem vertex_count_identifies_jurisdiction :
  forall j1 j2 : PolyhedralJurisdiction,
    vertex_count j1 = vertex_count j2 ->
    j1 = j2 \/
    (j1 = TangentTetrahedron /\ j2 = RegularTetrahedron) \/
    (j1 = RegularTetrahedron /\ j2 = TangentTetrahedron).
Proof.
  intros j1 j2 H.
  destruct j1; destruct j2; simpl in H; try lia; tauto.
Qed.

Theorem stellated_count_identifies_stellated :
  forall j : PolyhedralJurisdiction,
    vertex_count j = 8 -> j = StellatedTetrahedron.
Proof.
  intro j.
  destruct j; simpl; intro H; try lia; reflexivity.
Qed.

Theorem triakis_count_identifies_triakis :
  forall j : PolyhedralJurisdiction,
    vertex_count j = 12 -> j = TriakisTetrahedron.
Proof.
  intro j.
  destruct j; simpl; intro H; try lia; reflexivity.
Qed.
