module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Manifold.Algebra.LieGroup
public import Mathlib.GroupTheory.Commutator.Basic

@[expose] public section

namespace Mathoverflow462047

open scoped ContDiff Manifold

abbrev Euclidean (d : ℕ) := EuclideanSpace ℝ (Fin d)

noncomputable abbrev model (d : ℕ) := 𝓘(ℝ, Euclidean d)

/-- A Lie integral identifies `G` with the derived subgroup by a smooth injective
homomorphism. This allows the derived subgroup to be an immersed Lie subgroup.
When `connected` is true, the ambient group must also be connected. -/
def AdmitsIntegral {d : ℕ} (G : Type) [Group G] [TopologicalSpace G]
    [ChartedSpace (Euclidean d) G] (connected : Bool) : Prop :=
  ∃ (e : ℕ) (H : Type) (_ : Group H) (_ : TopologicalSpace H)
    (_ : ChartedSpace (Euclidean e) H),
    T2Space H ∧ SecondCountableTopology H ∧
    LieGroup (model e) ∞ H ∧
    (connected = true → ConnectedSpace H) ∧
    ∃ f : G →* H, Function.Injective f ∧ f.range = commutator H ∧
      ContMDiff (model d) (model e) ∞ f

universe u in
/-- Sharper topological strengthening of the MathOverflow 462047 disproof: there exists a connected,
simply connected 9-dimensional real Lie group `G` that admits a (disconnected, 2-component) Lie
integral, admits no connected Lie integral, and in fact admits no continuous injective homomorphism
onto the derived subgroup `commutator K` of any connected, locally compact, Hausdorff topological
group `K`. -/
theorem mathoverflow_462047_strong :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (_ : ChartedSpace (Euclidean 9) G)
      (_ : T2Space G) (_ : SecondCountableTopology G) (_ : LieGroup (model 9) ∞ G),
      SimplyConnectedSpace G ∧
      AdmitsIntegral (d := 9) G false ∧
      ¬ AdmitsIntegral (d := 9) G true ∧
      ∀ (K : Type u) [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
        [T2Space K] [LocallyCompactSpace K] [ConnectedSpace K] (f : G →* K),
        Function.Injective f → Continuous f → f.range ≠ commutator K := by
  sorry

/-- Disproof of MathOverflow 462047 (and Math Stack Exchange 4841998; Problem 10.20 of
Araújo–Cameron–Casolo–Matucci 2019): a connected, simply connected real Lie group that admits a
(disconnected) Lie-group integral need not admit any connected Lie-group integral. -/
theorem mathoverflow_462047 :
    ¬ (∀ (d : ℕ) (G : Type) [Group G] [TopologicalSpace G] [ChartedSpace (Euclidean d) G]
      [T2Space G] [SecondCountableTopology G]
      [LieGroup (model d) ∞ G],
      SimplyConnectedSpace G →
      AdmitsIntegral (d := d) G false → AdmitsIntegral (d := d) G true) := by
  sorry

end Mathoverflow462047
