# =========================================================================
# STANDALONE LAYER 0.5: EXTENDED PROOF-STRICT HARNESS
# =========================================================================

SHELL := /bin/bash

.ONESHELL:
.PHONY: all proof-strict clean

all: proof-strict

proof-strict:
	set -euo pipefail
	build_dir="$$(mktemp -d /tmp/tangent-lambda-polytope-coq.XXXXXX)"
	trap 'rm -rf "$$build_dir"' EXIT
	test -z "$$(find .omi -mindepth 2 -print -quit)"
	coqc -Q coq '' -noglob -o "$$build_dir/PolyhedralJurisdictions.vo" coq/PolyhedralJurisdictions.v
	coqc -Q "$$build_dir" '' -Q coq '' -noglob -o "$$build_dir/TangentLambdaTransform.vo" coq/TangentLambdaTransform.v
	coqc -Q "$$build_dir" '' -Q coq '' -noglob -o "$$build_dir/PolyhedralProperties.vo" coq/PolyhedralProperties.v
	coqc -Q "$$build_dir" '' -Q coq '' -noglob -o "$$build_dir/PolyhedralVertexProperties.vo" coq/PolyhedralVertexProperties.v
	coqchk -silent -o -Q "$$build_dir" '' TangentLambdaTransform PolyhedralProperties PolyhedralVertexProperties

clean:
	@echo "Standalone workspace is pristine; artifacts are containerized inside /tmp/."
