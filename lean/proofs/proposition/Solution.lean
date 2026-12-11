-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.Potts.StripDefects.HardinA229583Strip

open D5.S3.StatisticalMechanics.Potts.StripDefects

private theorem hardin229583Tail_eq (r : Fin 5 → Fin 3) (rs : List (Fin 5 → Fin 3)) :
    hardin229583TailDefects r rs =
      DefectTransfer.tailDefects HardinA229583StripData.horizontal
        HardinA229583StripData.antidiagonal r rs := by
  induction rs generalizing r with
  | nil => rfl
  | cons t ts ih =>
      simp only [hardin229583TailDefects, DefectTransfer.tailDefects, ih t,
        hardin229583BondDefects, DefectTransfer.bondDefects,
        hardin229583Horizontal, hardin229583Antidiagonal,
        HardinA229583StripData.horizontal, HardinA229583StripData.antidiagonal]

private theorem hardin229583Defects_eq (rs : List (Fin 5 → Fin 3)) :
    hardin229583Defects rs =
      DefectTransfer.defects HardinA229583StripData.horizontal
        HardinA229583StripData.antidiagonal rs := by
  cases rs with
  | nil => rfl
  | cons r rs =>
      simp only [hardin229583Defects, DefectTransfer.defects, hardin229583Tail_eq,
        hardin229583BondDefects, DefectTransfer.bondDefects,
        hardin229583Horizontal, HardinA229583StripData.horizontal]

private theorem hardin229583Count_eq (n : ℕ) :
    hardin229583Count n = HardinA229583Strip.a n := by
  unfold hardin229583Count HardinA229583Strip.a
  apply congrArg Finset.card
  ext a
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hardin229583Defects_eq] <;> rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro t
  simpa only [hardin229583Count_eq] using HardinA229583Strip.result t
