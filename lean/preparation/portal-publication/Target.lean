import Mathlib

open Polynomial Set Filter
open scoped Matrix Topology Interval

/-- The companion operator in the original coordinates `w,z`. -/
noncomputable def bkm16Companion (w z : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![-w, 1; -z, 0]

/-- The rational matrix potential of §4.3 on the invertible chart. -/
noncomputable def bkm16Potential (c : ℝ[X]) (w z : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  aeval (bkm16Companion w z) c * (bkm16Companion w z)⁻¹

/-- The paper's geodesic Hamiltonian plus the coefficient of the companion. -/
noncomputable def bkm16H (c : ℝ[X]) (w z pw pz : ℝ) : ℝ :=
  pw * pz + w * pz ^ 2 / 2 + bkm16Potential c w z 0 1

/-- The paper's first integral, with the negative of the scalar coefficient. -/
noncomputable def bkm16F (c : ℝ[X]) (w z pw pz : ℝ) : ℝ :=
  (-pw ^ 2 - 2 * w * pw * pz + (z - w ^ 2) * pz ^ 2) / 2 -
    bkm16Potential c w z 1 1

/-- One separated energy, used for both eigenvalues. -/
noncomputable def bkm16SeparatedEnergy (c : ℝ[X]) (x p : ℝ) : ℝ := p ^ 2 / 2 + c.eval x / x

/-- The energy-rescaled Hamiltonian in the signed square-root lift. -/
noncomputable def bkm16K (c : ℝ[X]) (E x u p P : ℝ) : ℝ :=
  (u ^ 2 * (bkm16SeparatedEnergy c x p - E * (x + u ^ 2)) + c.eval (-u ^ 2) - P ^ 2 / 8) /
    (x + u ^ 2)

/-- The second integral on the lifted energy surface. -/
noncomputable def bkm16LiftedIntegral (c : ℝ[X]) (E x p : ℝ) : ℝ :=
  x * E - bkm16SeparatedEnergy c x p

/-- Lifted canonical coordinates, ordered as ((x,u),(p,P)). -/
abbrev BKM16Phase := (ℝ × ℝ) × (ℝ × ℝ)

/-- Hamiltonian vector field in canonical coordinates on the trivialized cotangent chart. -/
noncomputable def bkm16HamiltonianField (G : BKM16Phase → ℝ) (s : BKM16Phase) : BKM16Phase :=
  let d := fderiv ℝ G s
  ((d ((0, 0), (1, 0)), d ((0, 0), (0, 1))),
    (-d ((1, 0), (0, 0)), -d ((0, 1), (0, 0))))

/-- The regularized Hamiltonian as a function on its canonical phase space. -/
noncomputable def bkm16LiftedHamiltonian (c : ℝ[X]) (E : ℝ) (s : BKM16Phase) : ℝ :=
  bkm16K c E s.1.1 s.1.2 s.2.1 s.2.2

/-- The physical time of a signed square-root path, centred at the wall. -/
noncomputable def bkm16PhysicalClock (u : ℝ → ℝ) (τ : ℝ) : ℝ :=
  ∫ v in 0..τ, u v ^ 2

/-- The signed square-root chart projected into separated cotangent coordinates. -/
noncomputable def bkm16FoldPhase (s : BKM16Phase) : BKM16Phase :=
  ((s.1.1, -s.1.2^2), (s.2.1, s.2.2 / (-2*s.1.2)))

/-- The separated cotangent coordinates projected into the original companion chart. -/
noncomputable def bkm16CompanionPhase (s : BKM16Phase) : BKM16Phase :=
  let x := s.1.1
  let y := s.1.2
  let p := s.2.1
  let r := s.2.2
  ((-x-y, x*y), ((y*r-x*p)/(x-y), (r-p)/(x-y)))

/-- The paper's Hamiltonian in canonical companion coordinates. -/
noncomputable def bkm16OriginalHamiltonian (c : ℝ[X]) (s : BKM16Phase) : ℝ :=
  bkm16H c s.1.1 s.1.2 s.2.1 s.2.2

noncomputable def bkm16Projection : BKM16Phase → BKM16Phase := bkm16CompanionPhase ∘ bkm16FoldPhase

/-- Ordered real roots and their cotangent coordinates on the companion chart. -/
noncomputable def bkm16OrderedRoots (z : BKM16Phase) : BKM16Phase :=
  let d := Real.sqrt (z.1.1^2 - 4*z.1.2)
  let x := (-z.1.1+d)/2
  let y := (-z.1.1-d)/2
  ((x,y), (-z.2.1+y*z.2.2, -z.2.1+x*z.2.2))

noncomputable def bkm16LiftedField (c : ℝ[X]) (E : ℝ) : BKM16Phase → BKM16Phase :=
  bkm16HamiltonianField (bkm16LiftedHamiltonian c E)

/-- The original solution in an outward parameter. The paper's physical time
is recovered as `t = σ*q`, where `σ = 1` on the right and `σ = -1` on the left. -/
def bkm16OriginalSide (c : ℝ[X]) (E J a p σ : ℝ) (η : ℝ → BKM16Phase) : Prop :=
  (∀ᶠ q in 𝓝[>] (0 : ℝ), (η q).1.2 ≠ 0 ∧
    HasDerivAt η (σ • bkm16HamiltonianField (bkm16OriginalHamiltonian c) (η q)) q ∧
    bkm16OriginalHamiltonian c (η q) = E ∧ bkm16F c (η q).1.1 (η q).1.2 (η q).2.1 (η q).2.2 = J) ∧
  Tendsto (fun q => ((η q).1, (η q).2.1)) (𝓝[>] (0 : ℝ)) (𝓝 ((-a,0),-p))

/-- Normalize a configuration velocity by the speed function of an auxiliary metric. -/
noncomputable def bkm16UnitVelocity (N : (ℝ × ℝ) × (ℝ × ℝ) → ℝ)
    (x v : ℝ × ℝ) : ℝ × ℝ :=
  (N (x,v))⁻¹ • v

/-- Physical velocity uses the original Hamiltonian time even on the incoming
germ parametrized by the positive distance from the endpoint. The cusp is
expressed by cubing the transverse displacement and squaring the time. -/
structure BKM16WallProfile (c : ℝ[X]) (a σ : ℝ) (η : ℝ → BKM16Phase) : Prop where
  momentum : Tendsto (fun q => |(η q).2.2|) (𝓝[>] (0 : ℝ)) atTop
  cusp : Tendsto (fun q => (-(bkm16OrderedRoots (η q)).1.2)^3 / q^2) (𝓝[>] (0 : ℝ))
    (𝓝 (9*c.eval 0/(2*a^2)))
  ray : ∀ N : (ℝ × ℝ) × (ℝ × ℝ) → ℝ,
    (∀ x v (r : ℝ), N (x,r • v) = |r| * N (x,v)) →
    0 < N ((-a,0),(1,-a)) →
    ContinuousAt N ((-a,0), σ • (1,-a)) →
    Tendsto (fun q => bkm16UnitVelocity N (η q).1 (bkm16HamiltonianField (bkm16OriginalHamiltonian c) (η q)).1)
      (𝓝[>] (0 : ℝ)) (𝓝 (σ • bkm16UnitVelocity N (-a,0) (1,-a)))

/-- The signed lifted solution and its physical clock, with their exact open
time domains. The original equations are imposed only at nonzero physical times. -/
structure BKM16PhysicalLift (c : ℝ[X]) (E J a p P : ℝ) (γ : ℝ → BKM16Phase) (b : ℝ) (S : ℝ → ℝ) : Prop where
  wall : γ 0 = ((a,0),(p,P))
  normal : HasDerivAt (fun τ => (γ τ).1.2) (-P/(4*a)) 0
  transverse : -P/(4*a) ≠ 0
  radius : 0 < b
  lower : bkm16PhysicalClock (fun τ => (γ τ).1.2) (-b) < 0
  upper : 0 < bkm16PhysicalClock (fun τ => (γ τ).1.2) b
  clock_mono : StrictMonoOn (bkm16PhysicalClock (fun τ => (γ τ).1.2)) (Icc (-b) b)
  lifted : ∀ τ ∈ Ioo (-b) b,
    HasDerivAt (bkm16PhysicalClock (fun τ => (γ τ).1.2)) ((γ τ).1.2^2) τ ∧
    HasDerivAt γ (bkm16LiftedField c E (γ τ)) τ ∧ 0 < (γ τ).1.1 ∧
    bkm16LiftedHamiltonian c E (γ τ) = 0 ∧ bkm16LiftedIntegral c E (γ τ).1.1 (γ τ).2.1 = J
  inverse_zero : S 0 = 0
  inverse_continuous : ContinuousOn S
    (Ioo (bkm16PhysicalClock (fun τ => (γ τ).1.2) (-b)) (bkm16PhysicalClock (fun τ => (γ τ).1.2) b))
  inverse_maps : MapsTo S
    (Ioo (bkm16PhysicalClock (fun τ => (γ τ).1.2) (-b)) (bkm16PhysicalClock (fun τ => (γ τ).1.2) b))
    (Ioo (-b) b)
  clock_inverse : ∀ t ∈
    Ioo (bkm16PhysicalClock (fun τ => (γ τ).1.2) (-b)) (bkm16PhysicalClock (fun τ => (γ τ).1.2) b),
    bkm16PhysicalClock (fun τ => (γ τ).1.2) (S t) = t
  inverse_clock : ∀ τ ∈ Ioo (-b) b, S (bkm16PhysicalClock (fun τ => (γ τ).1.2) τ) = τ
  original : ∀ t ∈
    Ioo (bkm16PhysicalClock (fun τ => (γ τ).1.2) (-b)) (bkm16PhysicalClock (fun τ => (γ τ).1.2) b),
    t ≠ 0 →
    let η := bkm16Projection ∘ γ ∘ S
    HasDerivAt η (bkm16HamiltonianField (bkm16OriginalHamiltonian c) (η t)) t ∧
    bkm16OriginalHamiltonian c (η t) = E ∧ bkm16F c (η t).1.1 (η t).1.2 (η t).2.1 (η t).2.2 = J
  wall_limit : Tendsto (fun t =>
    (((bkm16Projection ∘ γ ∘ S) t).1, ((bkm16Projection ∘ γ ∘ S) t).2.1)) (𝓝[≠] (0 : ℝ)) (𝓝 ((-a,0),-p))
  scaled_momentum : Tendsto (fun t => (γ (S t)).1.2 * ((bkm16Projection ∘ γ ∘ S) t).2.2)
    (𝓝[≠] (0 : ℝ)) (𝓝 (-P/(2*a)))

/-- Bolsinov–Konyaev–Matveev, arXiv:2611.39065v1, §4.3, Problem 16.
    Local reflection at the lower zero eigenvalue with cofinal approach. -/
def wishpool_target_prop : Prop :=
  ∀ (c : ℝ[X]), c.Monic → c.natDegree = 5 →
    (∃ r : Fin 5 → ℝ, StrictMono r ∧ ∀ i, c.eval (r i) = 0) →
    0 < c.eval 0 →
    ∀ (I : Set ℝ) (η : ℝ → BKM16Phase) (σ s : ℝ),
      IsOpen I → Convex ℝ I → (σ = 1 ∨ σ = -1) → s ∈ I →
      (∀ t ∈ I, (η t).1.2 ≠ 0 ∧ 0 ≤ (η t).1.1^2 - 4*(η t).1.2 ∧
        HasDerivAt η (σ • bkm16HamiltonianField (bkm16OriginalHamiltonian c) (η t)) t) →
      (∀ ε > 0, ∀ v ∈ I, ∃ t ∈ I, v ≤ t ∧ |(bkm16OrderedRoots (η t)).1.2| < ε) →
    let E := bkm16OriginalHamiltonian c (η s)
    let J := bkm16F c (η s).1.1 (η s).1.2 (η s).2.1 (η s).2.2
    ∃ T a p : ℝ, IsLUB I T ∧ 0 < a ∧ bkm16SeparatedEnergy c a p = a*E-J ∧
      Tendsto (fun t => (bkm16OrderedRoots (η t)).1.1) (𝓝[<] T) (𝓝 a) ∧
      Tendsto (fun t => (bkm16OrderedRoots (η t)).1.2) (𝓝[<] T) (𝓝 0) ∧
      Tendsto (fun t => (bkm16OrderedRoots (η t)).2.1) (𝓝[<] T) (𝓝 p) ∧
      let incoming := fun q => η (T-q)
      bkm16OriginalSide c E J a p (-σ) incoming ∧ BKM16WallProfile c a (-σ) incoming ∧
      ∃ outgoing : ℝ → BKM16Phase, bkm16OriginalSide c E J a p σ outgoing ∧
        BKM16WallProfile c a σ outgoing ∧
        (∀ ζ, bkm16OriginalSide c E J a p σ ζ → ζ =ᶠ[𝓝[>] (0 : ℝ)] outgoing) ∧
        ∀ P : ℝ, P^2 = 8*c.eval 0 →
          ∃ γ b S, BKM16PhysicalLift c E J a p P γ b S ∧
            Tendsto (fun τ => bkm16PhysicalClock (fun v => (γ v).1.2) τ / τ^3) (𝓝[≠] (0 : ℝ))
              (𝓝 (c.eval 0/(6*a^2))) ∧
            (∀ᶠ q in 𝓝[>] (0 : ℝ),
              let t := -σ*q
              let u := fun τ => (γ τ).1.2
              t ∈ Ioo (bkm16PhysicalClock u (-b)) (bkm16PhysicalClock u b) ∧
              S t ∈ Ioo (-b) b ∧ 0 < -σ*S t ∧ u (S t) ≠ 0 ∧
              HasDerivAt S ((u (S t))^2)⁻¹ t ∧ incoming q = bkm16Projection (γ (S t))) ∧
            outgoing =ᶠ[𝓝[>] (0 : ℝ)] fun q => bkm16Projection (γ (S (σ*q)))
