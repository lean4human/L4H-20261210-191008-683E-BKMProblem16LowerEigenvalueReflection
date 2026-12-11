-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Geometry.Nijenhuis.OriginalInput

open Polynomial
open D5.S3.Geometry.Nijenhuis.SimpleWallRegularization
open D5.S3.Geometry.Nijenhuis.ReverseAttachment
open D5.S3.Geometry.Nijenhuis.WallReflection
open D5.S3.Geometry.Nijenhuis.OriginalInput

private theorem bkm16_wallProfile_of_upstream
    {c : ℝ[X]} {a σ : ℝ} {η : ℝ → BKM16Phase}
    (h : WallProfile c a σ η) : BKM16WallProfile c a σ η :=
  ⟨h.momentum, h.cusp, h.ray⟩

private theorem bkm16_physicalLift_of_upstream
    {c : ℝ[X]} {E J a p P : ℝ} {γ : ℝ → BKM16Phase}
    {b : ℝ} {S : ℝ → ℝ}
    (h : PhysicalLift c E J a p P γ b S) :
    BKM16PhysicalLift c E J a p P γ b S :=
  ⟨h.wall, h.normal, h.transverse, h.radius, h.lower, h.upper,
    h.clock_mono, h.lifted, h.inverse_zero, h.inverse_continuous,
    h.inverse_maps, h.clock_inverse, h.inverse_clock, h.original,
    h.wall_limit, h.scaled_momentum⟩

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro c hm hdeg hroots hc I η σ s ho hI hσ hs hη hvisit
  obtain ⟨T, a, p, hT, ha, hwall, hx, hy, hp, hin, hinProfile,
    outgoing, hout, houtProfile, hunique, hlift⟩ :=
    problem16_real c hm hdeg hc (I := I) (η := η) (σ := σ) (s := s)
      ho hI hσ hs hη hvisit
  refine ⟨T, a, p, hT, ha, hwall, hx, hy, hp, hin,
    bkm16_wallProfile_of_upstream hinProfile, outgoing, hout,
    bkm16_wallProfile_of_upstream houtProfile, hunique, ?_⟩
  intro P hP
  obtain ⟨γ, b, S, hphysical, hclock, hinClock, houtClock⟩ := hlift P hP
  exact ⟨γ, b, S, bkm16_physicalLift_of_upstream hphysical,
    hclock, hinClock, houtClock⟩
