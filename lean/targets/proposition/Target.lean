import Mathlib

-- The ordered column pairs give the endpoints within one row or in two successive rows.
def hardin229583Horizontal : Finset (Fin 5 × Fin 5) :=
  Finset.univ.image fun j : Fin 4 => (j.castSucc, j.succ)

def hardin229583Antidiagonal : Finset (Fin 5 × Fin 5) :=
  Finset.univ.image fun j : Fin 4 => (j.succ, j.castSucc)

def hardin229583BondDefects (edges : Finset (Fin 5 × Fin 5))
    (r t : Fin 5 → Fin 3) : ℕ :=
  (edges.filter fun e => r e.1 = t e.2).card

-- With r already counted, each next row contributes cross-row and in-row defects.
def hardin229583TailDefects : (Fin 5 → Fin 3) → List (Fin 5 → Fin 3) → ℕ
  | _, [] => 0
  | r, t :: ts =>
      hardin229583BondDefects hardin229583Antidiagonal r t +
        hardin229583BondDefects hardin229583Horizontal t t +
        hardin229583TailDefects t ts

def hardin229583Defects : List (Fin 5 → Fin 3) → ℕ
  | [] => 0
  | r :: rs =>
      hardin229583BondDefects hardin229583Horizontal r r + hardin229583TailDefects r rs

-- finProdFinEquiv ranks the cell (i, j) by 5 * i + j.
def hardin229583Normal {n : ℕ} (a : Fin n × Fin 5 → Fin 3) : Prop :=
  ∀ (p : Fin n × Fin 5) (c : Fin 3), c < a p →
    ∃ q : Fin n × Fin 5, finProdFinEquiv q < finProdFinEquiv p ∧ a q = c

private instance hardin229583DecidableNormal {n : ℕ} (a : Fin n × Fin 5 → Fin 3) :
    Decidable (hardin229583Normal a) := by
  unfold hardin229583Normal
  infer_instance

def hardin229583Count (n : ℕ) : ℕ :=
  (Finset.univ.filter fun a : Fin n × Fin 5 → Fin 3 =>
    hardin229583Defects (List.ofFn fun i j => a (i, j)) = 1 ∧ hardin229583Normal a).card

def wishpool_target_prop : Prop :=
  ∀ t : ℕ, (hardin229583Count (t + 5) : ℤ) =
    30 * (hardin229583Count (t + 4) : ℤ) - 261 * (hardin229583Count (t + 3) : ℤ) +
      540 * (hardin229583Count (t + 2) : ℤ) - 324 * (hardin229583Count (t + 1) : ℤ)
