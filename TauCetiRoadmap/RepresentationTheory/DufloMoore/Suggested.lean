import TauCeti.RepresentationTheory.Continuous.Unitary.SquareIntegrable
import Mathlib.Analysis.InnerProductSpace.LinearPMap
import Mathlib.MeasureTheory.Group.ModularCharacter

/-!
# Duflo–Moore operators

The definitive roadmap is `README.md`. These suggested signatures illustrate the main
interfaces for the one-coefficient criterion, existence and uniqueness, covariance, and
comparison with scalar formal degree. The admitted proofs are implementation targets.
-/

open MeasureTheory ContRepresentation
open scoped InnerProductSpace ComplexConjugate

namespace TauCetiRoadmap.RepresentationTheory.DufloMoore

variable {G H : Type*} [Group G] [MeasurableSpace G]
  [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  {π : ContRepresentation ℂ G H} {μ : Measure G}

/-- The window operator for left Haar measure, with its maximal admissible domain. -/
structure IsDufloMoore (π : ContRepresentation ℂ G H) (μ : Measure G)
    (C : H →ₗ.[ℂ] H) : Prop where
  selfAdjoint : IsSelfAdjoint C
  positive (u : C.domain) : 0 ≤ (inner ℂ (C u) (u : H)).re
  domain_eq : C.domain = π.squareIntegrableVectors μ
  orthogonality (u v : C.domain) (a b : H) :
    ∫ g, conj ⟪π g u, a⟫_ℂ * ⟪π g v, b⟫_ℂ ∂μ = ⟪C v, C u⟫_ℂ * ⟪a, b⟫_ℂ

/-- One square-integrable coefficient at a nonzero signal makes its window admissible. -/
theorem admissible_of_memLp_coefficient [MeasurableMul G] [μ.IsMulLeftInvariant]
    (hirr : π.IsTopologicallyIrreducible) (hu : π.IsUnitary) {u a : H} (ha : a ≠ 0)
    (hsq : MemLp (fun g ↦ ⟪π g u, a⟫_ℂ) 2 μ) : u ∈ π.squareIntegrableVectors μ := by
  sorry

variable [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [BorelSpace G]
  [μ.IsHaarMeasure] [μ.Regular]

/-- The positive window operator exists uniquely from one nonzero coefficient in L². -/
theorem existsUnique_dufloMoore (hirr : π.IsTopologicallyIrreducible) (hu : π.IsUnitary)
    (hπ : ∀ v, Continuous fun g ↦ π g v) {u a : H} (hu₀ : u ≠ 0) (ha₀ : a ≠ 0)
    (hsq : MemLp (fun g ↦ ⟪π g u, a⟫_ℂ) 2 μ) : ∃! C, IsDufloMoore π μ C := by
  sorry

/-- Graph membership states domain invariance and the operator identity together. -/
theorem covariance {C : H →ₗ.[ℂ] H} (hC : IsDufloMoore π μ C)
    (hu : π.IsUnitary) (hπ : ∀ v, Continuous fun g ↦ π g v) (g : G) (u : C.domain) :
    (π g u, (Real.sqrt (Measure.modularCharacter g) : ℂ) • π g (C u)) ∈ C.graph := by
  sorry

/-- With scalar formal degree, the full-domain window operator acts by the inverse square root. -/
theorem scalar_of_hasFormalDegree {d : ℝ} {C : H →ₗ.[ℂ] H}
    (hπ : ∀ v, Continuous fun g ↦ π g v) (hd : π.HasFormalDegree μ d)
    (hC : IsDufloMoore π μ C) :
    C.domain = ⊤ ∧ ∀ u : C.domain, C u = ((Real.sqrt d)⁻¹ : ℂ) • (u : H) := by
  sorry

end TauCetiRoadmap.RepresentationTheory.DufloMoore
