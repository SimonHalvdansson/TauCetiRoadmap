# Roadmap: Duflo–Moore operators for square-integrable representations

**Summary.** Let a locally compact group act unitarily, strongly continuously and
topologically irreducibly on a complex Hilbert space. Fix a regular left Haar measure.
If the matrix coefficient of one pair of nonzero vectors belongs to L², a unique positive
self-adjoint operator on the space of the representation describes the inner products of
all square-integrable coefficients. Its domain consists exactly of the admissible windows.
Translating a window scales the operator by the square root of the modular character.
For a unimodular group the operator is a scalar determined by the formal degree.

Tau Ceti's continuous unitary representation theory supplies the coefficient maps and Schur's
lemma. Its unbounded operator theory supplies the graph and adjoint constructions.
The scalar specialization connects the result to the formal degree used by
[VonNeumannAlgebras Layer 9](../../VonNeumannAlgebras/README.md).
Layer 1 builds the admissible domain from one coefficient. Layer 2 constructs the operator
and gives its covariance, right Haar formula and scalar specialization.

## Conventions

Write `Wᵤ a(x) = ⟪π(x)u, a⟫`, conjugate-linear in the window `u` and linear in the signal `a`.
Write `μ` for the fixed regular left Haar measure on the Borel sets of `G` and
`δ(g)` for the factor by which the map `x ↦ xg` scales μ under pushforward.
Use the pushforward of `μ` by inversion for the paired right Haar measure.
Strong continuity means continuity of every orbit map. Irreducibility refers to closed
invariant subspaces. Layer 1 and the existence theorem in §2.1 use irreducibility. Once an operator satisfies
`IsDufloMoore`, §§2.2–2.3 use the hypotheses stated there.

## Layer 1: Admissible windows

Define a window `u` to be admissible if `Wᵤ a ∈ L²(μ)` for every signal `a`, including
the zero window in this linear space. Use the existing submodule
`ContRepresentation.squareIntegrableVectors` and its linear coefficient map `coeffLp`.
For an admissible window, `continuous_coeffLp` gives boundedness.
Prove `admissible_of_memLp_coefficient`, the one-coefficient criterion: if `a ≠ 0` and `Wᵤ a ∈ L²(μ)`, then `u` is admissible.
Prove that admissible windows form a dense, translation-invariant subspace when one
such window is nonzero.

Duflo–Moore, §3, Theorem 2 (p. 214), characterizes the representations by a nonzero
square-integrable coefficient. Theorem 3, item 1 (p. 215), identifies exactly which windows give an L²
coefficient for any fixed nonzero signal. These results apply to locally compact groups without a
second-countability hypothesis.

For the criterion, fix the window and take the maximal signal operator into L².
Its graph is closed by almost-everywhere subsequence convergence, and it intertwines the
representation with left translation. Schur's lemma applied to the first graph projection
times its adjoint makes this product scalar. A nonzero signal in the domain forces the
scalar to be nonzero, hence the projection is onto. For density in the window variable,
use right translation of the coefficient and irreducibility.

*Needs:* Tau Ceti square-integrable vectors, left regular representation, Hilbert graph spaces,
unitary Schur lemma and right translation of regular Haar measure; Mathlib L² convergence.

## Layer 2: Orthogonality and covariance

### 2.1 The operator on the admissible domain

In `existsUnique_dufloMoore`, construct a unique positive self-adjoint operator `C`
whose domain consists exactly of the admissible windows. For every pair of admissible windows `u,v` and all signals `a,b`, prove

    ∫ conj(Wᵤ a(x)) · Wᵥ b(x) dμ(x) = ⟪Cv, Cu⟫ · ⟪a, b⟫

This is Duflo–Moore, Theorem 3, item 2, equation (3), p. 215. The window operator
here is `C = K⁻¹ᐟ²` for the paper’s formal-degree operator `K`.

Give both the integral identity and the inner product of the existing L² coefficient maps.
For a construction, fix a unit signal `e` and take the closed linear operator
`Tu = conj(Wᵤ e)` into L² on its maximal domain. Layer 1 identifies that domain.
Apply the closed-operator polar decomposition to this map from the representation space
to L². Its modulus `C = |T|` has the same domain as `T`, and `‖Cu‖ = ‖Tu‖` because the polar
factor is isometric on the closure of the range of `C`. Schur's lemma and polarization
give the mixed identity. For uniqueness, evaluate the identity at `a = b = e`. Two candidate
operators then have the same domain and the same closed form. Their adjoint products
represent that form and hence coincide. Taking the unique positive square root gives
equality of the operators.

*Needs:* Layer 1; VonNeumannAlgebras V10.ClosedOperators; Mathlib complex polarization.

**Check.** Let the trivial group act on ℂ with Haar mass one. The identity operator
satisfies the formula. With windows `u=1`, `v=i` and signals `a=b=1`, the integral
is `-i`, agreeing with `⟪i, 1⟫`. Interchanging the windows on the right would give `i`.

### 2.2 Modular covariance and the inverse

Given `IsDufloMoore π μ C` and strong continuity, prove that `C` is injective with dense range. For unitary `π`, prove
`covariance` and its inverse form on their respective invariant domains.

    C π(g)u = √δ(g) · π(g)Cu
    C⁻¹ π(g)y = (√δ(g))⁻¹ · π(g)C⁻¹y

In the paper’s notation (pp. 210–211), `δ(g) = Δ(g)⁻¹`. Applying the definition of
semi-invariance (equation (1), p. 211) to the weight `Δ⁻¹` of `K` in Theorem 3 gives
these factors for `C = K⁻¹ᐟ²` and its inverse.

For the paired right Haar measure prove the orthogonality formula of §2.1 with both
coefficients evaluated at `x⁻¹`. The window operator in this formula is `C`.

*Needs:* §2.1; Tau Ceti modular character and unitary conjugation of partial operators;
Mathlib inversion of measures.

**Check.** In the positive affine group, right multiplication by the dilation `(2,0)`
sends `(a,b)` to `(2a,b)`. The pushforward of the left Haar density `a⁻² da db` is
twice that density. Thus right translation doubles the squared coefficient norm, and the
covariance factors for `C` and its inverse are respectively `√2` and `1/√2`.
See [SpecialFunctionsGroupModels §0.2](../../SpecialFunctionsGroupModels/README.md#02-solvable-and-nilpotent-groups-in-coordinates).

### 2.3 Agreement with scalar formal degree

For strongly continuous `π`, given `IsDufloMoore π μ C` and
`ContRepresentation.HasFormalDegree π μ d`, prove `scalar_of_hasFormalDegree`: `C` has full domain
and `Cu = d⁻¹ᐟ²u` everywhere. For unimodular `G` under the existence hypotheses of §2.1,
take a nonzero admissible window `u` from Layer 1.
Admissibility fixes `u` in the first slot of the coefficient. The scalar formal-degree
theorem fixes it in the second. Inversion preserves Haar measure here, so
`IsUnitary.lintegral_enorm_inner_sq_comm` interchanges the two slots in the squared
integral and supplies the hypothesis of `IsTopologicallyIrreducible.exists_hasFormalDegree`.
The positive scalar operator with factor `d⁻¹ᐟ²` then satisfies §2.1 by polarized
Schur orthogonality, so uniqueness identifies it with `C`. Duflo–Moore identify `K`
with the usual formal degree immediately after Theorem 3, p. 215.

*Needs:* §2.1; Tau Ceti scalar formal degree and polarized Schur orthogonality.

**Check.** For an irreducible unitary representation of finite dimension `n > 0` of a compact
group with Haar probability, the existing formal degree is `n`. Thus the window operator
acts by `1/√n`, and two unit vectors have squared coefficient integral `1/n`.

## Scope and ownership

The representation-specific results belong alongside `TauCeti.RepresentationTheory.Continuous.Unitary.SquareIntegrable`.
VonNeumannAlgebras V10.ClosedOperators supplies the general polar decomposition.
VonNeumannAlgebras Layer 9 uses the scalar formal degree for its lattice dimension formula.
The compatibility theorem in §2.3 uses that same normalization.

## Exact supplier contracts

### From continuous unitary representation theory

Use `ContRepresentation`, `IsTopologicallyIrreducible`, `IsUnitary`,
`squareIntegrableVectors`, `coeffLp` and `IsTopologicallyIrreducible.exists_hasFormalDegree`
from the continuous representation modules. Use `TauCeti.RepresentationTheory.Continuous.LeftRegular.Basic` and
`TauCeti.RepresentationTheory.Continuous.GraphSpace` for the action on the graph, and `TauCeti.RepresentationTheory.Continuous.Unitary.Schur.Basic`
for scalar endomorphisms. The polarized scalar relation is in
`TauCeti.RepresentationTheory.Continuous.Unitary.Schur.Orthogonality`.

### From measure and operator theory

Use `Measure.modularCharacter` and the regular-Haar right-translation formula in
`TauCeti.MeasureTheory.Group.ModularCharacter`. Use Mathlib's `LinearPMap` for operators
with domains.

### From VonNeumannAlgebras

Use the closed-operator contract in [V10.ClosedOperators](../../VonNeumannAlgebras/README.md#layer-10-affiliated-operators-and-tomitatakesaki-theory)
for the densely defined coefficient operator from the representation space to L². It supplies
the positive modulus, equality of its domain with the coefficient operator's domain, and
the polar partial isometry between the two Hilbert spaces, with initial space the closure of the range of the modulus.

## References

- M. Duflo and C. C. Moore, [*On the regular representation of a nonunimodular locally
  compact group*](https://doi.org/10.1016/0022-1236(76)90079-3), J. Funct. Anal. 21
  (1976), 209–243.
