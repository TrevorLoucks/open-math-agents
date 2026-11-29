/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
import OMAReductions.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2
import OverlapSound

/-! Bind the finite covering certificate to the exact registered overlap hypothesis. -/

namespace Erdos396OverlapCompact

theorem exact_refutation_from_coverage
    (h : Erdos396Overlap.NoFullWindow 46268288 92536550) :
    ¬ OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2 := by
  classical
  unfold OMA.R_Erdos396_erdos_396_R1_H2_R1_H2_R2_H2_R1_H2_R2_H1_R2.H2
  rintro ⟨D, hD⟩
  refine Erdos396Overlap.overlap_fails h D _ _ ?_ ?_ (hD 359 (by decide))
  all_goals
    intro n
    simp only [Finset.mem_filter, Erdos396Overlap.Fits]

end Erdos396OverlapCompact

#print axioms Erdos396OverlapCompact.exact_refutation_from_coverage
