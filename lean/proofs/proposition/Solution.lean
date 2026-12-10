-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Geometry.Riemannian.ZimmermannStoyeCodimensionOneCurvature

open D5.S3.Geometry.Riemannian.ZimmermannStoyeCodimensionOneCurvature

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim,
    ZimmermannStoyeStiefel.orthonormalTangentBlocks, orthonormalTangentBlocks,
    ZimmermannStoyeStiefel.euclideanSectionalCurvature, euclideanSectionalCurvature] using result
