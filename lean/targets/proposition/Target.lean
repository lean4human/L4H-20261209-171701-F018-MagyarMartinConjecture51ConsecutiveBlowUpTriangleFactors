import Mathlib.Combinatorics.SimpleGraph.Clique

/-- A partition of the vertex set into three-vertex cliques. -/
def MagyarMartin51.HasTriangleFactor {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ F : Finset (Finset V), (∀ T ∈ F, G.IsNClique 3 T) ∧
    (∀ v : V, ∃! T, T ∈ F ∧ v ∈ T)

/-- Two vertices in the uniform blow-up are adjacent when their originals are adjacent. -/
def MagyarMartin51.blowUp {V : Type*} (G : SimpleGraph V) (t : ℕ) :
    SimpleGraph (V × Fin t) :=
  G.comap Prod.fst

/-- Magyar–Martin, arXiv:1605.06647v1, Conjecture 5.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (t : ℕ), 0 < t →
    MagyarMartin51.HasTriangleFactor (MagyarMartin51.blowUp G t) ∧
      MagyarMartin51.HasTriangleFactor (MagyarMartin51.blowUp G (t + 1)) →
    MagyarMartin51.HasTriangleFactor G
