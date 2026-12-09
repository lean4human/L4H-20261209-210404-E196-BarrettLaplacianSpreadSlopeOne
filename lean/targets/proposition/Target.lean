import Mathlib

open scoped BigOperators

/-- The out-degree Laplacian of a directed graph. -/
noncomputable def BCE20.laplacian {n : ℕ} (G : Digraph (Fin n)) : Matrix (Fin n) (Fin n) ℝ :=
  Matrix.diagonal (fun i => ∑ j : Fin n,
    @ite ℝ (G.Adj i j) (Classical.propDecidable _) 1 0) -
    Matrix.of (fun i j => @ite ℝ (G.Adj i j) (Classical.propDecidable _) 1 0)

/-- Real quadratic values on zero-sum Euclidean unit vectors. -/
noncomputable def BCE20.quadraticValues {n : ℕ} (G : Digraph (Fin n)) : Set ℝ :=
  {t : ℝ | ∃ x : EuclideanSpace ℝ (Fin n),
    (∑ i : Fin n, x i) = 0 ∧ ‖x‖ = 1 ∧
    t = dotProduct (fun i => x i) ((BCE20.laplacian G).mulVec (fun i => x i))}

/-- The lower restricted quadratic extremum. -/
noncomputable def BCE20.alpha {n : ℕ} (G : Digraph (Fin n)) : ℝ := sInf (BCE20.quadraticValues G)

/-- The upper restricted quadratic extremum. -/
noncomputable def BCE20.beta {n : ℕ} (G : Digraph (Fin n)) : ℝ := sSup (BCE20.quadraticValues G)

/-- The Laplacian spread. -/
noncomputable def BCE20.spread {n : ℕ} (G : Digraph (Fin n)) : ℝ := BCE20.beta G - BCE20.alpha G

/-- A single real intercept for every loopless unweighted digraph of order at least two. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, ∀ (n : ℕ), 2 ≤ n → ∀ (G : Digraph (Fin n)),
    (∀ i : Fin n, ¬ G.Adj i i) → BCE20.spread G ≤ (n : ℝ) + C
