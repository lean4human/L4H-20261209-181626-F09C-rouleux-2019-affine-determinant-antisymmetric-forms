-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Fermionic.AffineDeterminantAntisymmetricForms

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    RouleuxAffineDeterminant.IsAlternating,
    RouleuxAffineDeterminant.affineDet,
    RouleuxAffineDeterminant.IsNondegenerate,
    D5.S3.Quantum.Fermionic.AffineDeterminantAntisymmetricForms.IsAlternating,
    D5.S3.Quantum.Fermionic.AffineDeterminantAntisymmetricForms.affineDet,
    D5.S3.Quantum.Fermionic.AffineDeterminantAntisymmetricForms.IsNondegenerate] using
    D5.S3.Quantum.Fermionic.AffineDeterminantAntisymmetricForms.result
