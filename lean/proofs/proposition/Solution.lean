-- trureturing-ref: bc2c45b99fc421ed864598875c939e46c488e8af
import Target
import D5.S1.Words.LatticePaths.CourtielConjecture21Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S1.Words.LatticePaths.CourtielConjecture21Refutation.claim
  exact D5.S1.Words.LatticePaths.CourtielConjecture21Refutation.result
