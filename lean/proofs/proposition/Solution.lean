-- trureturing-ref: 76d1f264787e2e77f8e41874d41b5ceb1bae65eb
import Target
import D5.S3.Quantum.Walks.VirenP8.ExplicitDensity

theorem wishpool_solution : wishpool_target_prop := by
  have hadj :
      D5.S3.Quantum.Walks.VirenP8.Physical.adjacency = VirenP8DensityTarget.adjacency := by
    apply Matrix.ext
    intro u v
    fin_cases u <;> fin_cases v <;> first
      | rfl
      | norm_num [D5.S3.Quantum.Walks.VirenP8.Physical.adjacency, VirenP8DensityTarget.adjacency]
  unfold wishpool_target_prop
  rw [← hadj]
  exact ⟨_, _, _, _, D5.S3.Quantum.Walks.VirenP8.ExplicitDensity.result⟩
