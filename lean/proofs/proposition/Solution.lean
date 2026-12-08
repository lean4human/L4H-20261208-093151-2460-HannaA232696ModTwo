-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S1.Recurrence.Residue.HannaA232696Congruences

theorem wishpool_solution : wishpool_target_prop := by
  intro A hA
  obtain ⟨a, hCoeff, hModTwo, _⟩ :=
    D5.S1.Recurrence.Residue.HannaA232696Congruences.result A hA
  exact ⟨a, hCoeff, hModTwo⟩
