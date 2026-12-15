-- trureturing-ref: 4671cd95a0f700fd358bde9559d16a2ede454712
import Target
import D5.S3.Combinatorics.SetFamilies.FourWiseHole

theorem wishpool_solution : wishpool_target_prop := by
  intro n _ F hc hd hu hHole
  exact D5.S3.Combinatorics.SetFamilies.FourWiseHole.minimum_degree_of_three_point_hole F hc hd hu hHole
