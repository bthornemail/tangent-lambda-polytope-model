(* =========================================================================
   TangentLambdaTransform.v - BRANCHLESS STEP DETERMINISM PROOF
   ========================================================================= *)

Require Import Coq.ZArith.ZArith.
Require Import Coq.micromega.Lia.
Require Import PolyhedralJurisdictions.

Open Scope Z_scope.

Definition word64_modulus : Z := 18446744073709551616.
Definition word64_mask : Z := 18446744073709551615.
Definition word16_mask : Z := 65535.

Definition ominoLocalIncidences : Z := 4320.
Definition metatronPreClosure : Z := 2097865012304223517.

Definition z_xor (a b : Z) : Z := Z.lxor a b.
Definition z_or (a b : Z) : Z := Z.lor a b.
Definition z_and (a b : Z) : Z := Z.land a b.

Definition z_word64 (a : Z) : Z := a mod word64_modulus.

Definition z_rotl64 (a shift : Z) : Z :=
  let n := shift mod 64 in
  z_and
    (z_or (Z.shiftl (z_word64 a) n)
          (Z.shiftr (z_word64 a) (64 - n)))
    word64_mask.

Definition z_rotr64 (a shift : Z) : Z :=
  let n := shift mod 64 in
  z_and
    (z_or (Z.shiftr (z_word64 a) n)
          (Z.shiftl (z_word64 a) (64 - n)))
    word64_mask.

(* Pure next-state transition model matching .omi/tangent_lambda.o. *)
Definition evaluate_tangent_lambda_block
    (ctx : PolytopeEngineContext)
    (inbound_lambda_token : Z) : (PolytopeEngineContext * Z) :=
  let base_4320 := inbound_lambda_token mod ominoLocalIncidences in
  let surface_4320_2 := base_4320 * ominoLocalIncidences in
  let horizon_4320_4 := surface_4320_2 * ominoLocalIncidences * ominoLocalIncidences in
  let left_torque := z_rotl64 inbound_lambda_token 1 in
  let right_torque := z_rotr64 (activeAxisState ctx) 2 in
  let blended := z_xor (z_xor left_torque right_torque) horizon_4320_4 in
  let next_coordinate := z_xor blended metatronPreClosure in
  let next_context := mkContext next_coordinate (z_and next_coordinate word16_mask) in
  (next_context, next_coordinate).

Theorem verified_execution_step_deterministic :
  forall (ctx1 ctx2 : PolytopeEngineContext) (token : Z),
    ctx1 = ctx2 ->
    evaluate_tangent_lambda_block ctx1 token =
    evaluate_tangent_lambda_block ctx2 token.
Proof.
  intros ctx1 ctx2 token H.
  subst.
  reflexivity.
Qed.

Theorem next_context_axis_matches_coordinate :
  forall (ctx next_ctx : PolytopeEngineContext) (token next_coordinate : Z),
    evaluate_tangent_lambda_block ctx token = (next_ctx, next_coordinate) ->
    activeAxisState next_ctx = next_coordinate.
Proof.
  intros ctx next_ctx token next_coordinate H.
  unfold evaluate_tangent_lambda_block in H.
  inversion H.
  reflexivity.
Qed.

Theorem next_context_word_is_low_16_mask :
  forall (ctx next_ctx : PolytopeEngineContext) (token next_coordinate : Z),
    evaluate_tangent_lambda_block ctx token = (next_ctx, next_coordinate) ->
    currentWordContext next_ctx = z_and next_coordinate word16_mask.
Proof.
  intros ctx next_ctx token next_coordinate H.
  unfold evaluate_tangent_lambda_block in H.
  inversion H.
  reflexivity.
Qed.

Lemma omino_local_incidences_positive : ominoLocalIncidences > 0.
Proof.
  unfold ominoLocalIncidences.
  lia.
Qed.
