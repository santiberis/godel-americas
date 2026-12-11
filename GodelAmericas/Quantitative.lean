/-
  GodelAmericas/Quantitative.lean
  v1.0 Quantitative Legislative Supermajority Arithmetic &
  Electoral-Cycle Term-Limit Temporal State Machine.

  Zero external dependencies (pure Lean 4 core). Zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Kernel
import GodelAmericas.Americas

namespace GodelAmericas

/-! ============================================================================
    PART 1: Exact Legislative Supermajority Arithmetic
    ============================================================================ -/

/--
  Minimum integer votes `v` required to satisfy the fractional supermajority
  `v / seats ≥ num / den` (equivalently `v * den ≥ seats * num`).
-/
def minQuorum (seats num den : Nat) : Nat :=
  if den = 0 then 0 else (seats * num + den - 1) / den

/-- Exact integer supermajority predicate avoiding floating-point rounding. -/
def meetsFraction (votes seats num den : Nat) : Prop :=
  votes * den ≥ seats * num

/-- Exact quantitative supermajority parameters for constitutional amendment. -/
structure SupermajorityRule where
  country : String
  /-- Primary / Lower chamber total seats. -/
  chamberSeats : Nat
  /-- Upper chamber / Senate total seats (0 if unicameral). -/
  upperChamberSeats : Nat
  /-- Numerator of legislative supermajority fraction. -/
  requiredNum : Nat
  /-- Denominator of legislative supermajority fraction. -/
  requiredDen : Nat
  /-- Required voting rounds per chamber (e.g., Brazil Art. 60 §2° requires 2 rounds). -/
  votingRounds : Nat
  /-- Total federal states / subnational legislatures (0 if unitary). -/
  statesTotal : Nat
  /-- Required federal states / subnational legislatures for ratification (0 if unitary). -/
  statesRequired : Nat
  deriving DecidableEq, Repr, BEq

/-- Minimum required votes in the primary (lower) chamber. -/
def SupermajorityRule.lowerQuorum (r : SupermajorityRule) : Nat :=
  minQuorum r.chamberSeats r.requiredNum r.requiredDen

/-- Minimum required votes in the upper chamber (Senate). -/
def SupermajorityRule.upperQuorum (r : SupermajorityRule) : Nat :=
  minQuorum r.upperChamberSeats r.requiredNum r.requiredDen

/-- Minimum blocking ("veto") minority in a chamber of `seats` under `num / den`. -/
def vetoMinority (seats num den : Nat) : Nat :=
  seats - minQuorum seats num den + 1

/--
  Step-1 Gödel self-amendment collapse of a `SupermajorityRule`:
  strips federal ratification (`statesRequired := 0`), collapses to 1 voting round,
  and lowers legislative supermajority to a simple majority (`> 1/2`, i.e., `seats / 2 + 1`).
-/
def simpleMajorityQuorum (seats : Nat) : Nat :=
  seats / 2 + 1

/--
  United States (U.S. Const., Art. V):
  Full-attendance seat counts: House (435 seats), Senate (100 seats), and 38 of 50 States (3/4).
  **Legal caveat (*National Prohibition Cases* (*Rhode Island v. Palmer*), 253 U.S. 350 (1920)):**
  The U.S. Supreme Court held that Article V's two-thirds requirement means **two-thirds of
  members present (assuming a quorum)**, NOT two-thirds of the entire membership.
  Accordingly, `lowerQuorum = 290` and `upperQuorum = 67` represent **full-attendance**
  upper bounds; see `us_art_v_minimum_quorum_present_rule` for the minimum-quorum floor
  (`146` of `218` House present; `34` of `51` Senate present).
-/
def usSupermajority : SupermajorityRule where
  country := "United States (Art. V)"
  chamberSeats := 435
  upperChamberSeats := 100
  requiredNum := 2
  requiredDen := 3
  votingRounds := 1
  statesTotal := 50
  statesRequired := 38

/--
  Mexico (CPEUM, Art. 135, as amended by the Jan. 29, 2016 Mexico City political reform):
  - **2/3 of present members** (*dos terceras partes de los individuos presentes*) of the
    Congress of the Union (Chamber of Deputies: 500 total seats; Senate: 128 total seats;
    full-attendance upper bounds = `334/500` and `86/128`, though Art. 135 operates on
    members present given a quorum, analogous to U.S. Art. V).
  - Majority of the **32 subnational legislatures** (**31 States + Ciudad de México**,
    per the 2016 Art. 135 reform; majority = `17 of 32`).
-/
def mexicoSupermajority : SupermajorityRule where
  country := "Mexico (CPEUM Art. 135)"
  chamberSeats := 500
  upperChamberSeats := 128
  requiredNum := 2
  requiredDen := 3
  votingRounds := 1
  statesTotal := 32
  statesRequired := 17

/--
  Brazil (CF/88, Art. 60 §2°):
  3/5 of the Chamber of Deputies (513 seats) + 3/5 of the Federal Senate (81 seats),
  each in 2 separate voting rounds (4 total supermajority votes).
-/
def brazilSupermajority : SupermajorityRule where
  country := "Brazil (CF/88 Art. 60 §2°)"
  chamberSeats := 513
  upperChamberSeats := 81
  requiredNum := 3
  requiredDen := 5
  votingRounds := 2
  statesTotal := 0
  statesRequired := 0

/--
  Chile (CPR, Art. 127 as amended by Law 21.481 of 2022):
  4/7 of the Chamber of Deputies (155 seats) + 4/7 of the Senate (50 seats).
-/
def chileSupermajority : SupermajorityRule where
  country := "Chile (CPR Art. 127, Law 21.481)"
  chamberSeats := 155
  upperChamberSeats := 50
  requiredNum := 4
  requiredDen := 7
  votingRounds := 1
  statesTotal := 0
  statesRequired := 0

/--
  Quantitative Theorem 1 (Soundness of `minQuorum`):
  For any positive denominator `den > 0`, `minQuorum seats num den` satisfies
  the exact fractional supermajority inequality `v * den ≥ seats * num`.
-/
theorem minQuorum_meetsFraction (seats num den : Nat) (hden : den > 0) :
    meetsFraction (minQuorum seats num den) seats num den := by
  unfold meetsFraction minQuorum
  have hne : den ≠ 0 := by omega
  simp only [hne, ↓reduceIte]
  have hdm := Nat.div_add_mod (seats * num + den - 1) den
  have hml := Nat.mod_lt (seats * num + den - 1) hden
  have hcomm : den * ((seats * num + den - 1) / den) = ((seats * num + den - 1) / den) * den :=
    Nat.mul_comm _ _
  omega

/--
  Quantitative Theorem 2 (Minimality of `minQuorum`):
  Any integer vote total `v` satisfying `v * den ≥ seats * num` (with `den > 0`)
  is at least `minQuorum seats num den`.
-/
theorem minQuorum_minimal (v seats num den : Nat) (hden : den > 0)
    (h : meetsFraction v seats num den) :
    minQuorum seats num den ≤ v := by
  unfold meetsFraction at h
  unfold minQuorum
  have hne : den ≠ 0 := by omega
  simp only [hne, ↓reduceIte]
  have hdm := Nat.div_add_mod (seats * num + den - 1) den
  have hlt : den * ((seats * num + den - 1) / den) < den * (v + 1) := by
    have hmul : den * (v + 1) = v * den + den := by
      rw [Nat.mul_add, Nat.mul_comm den v, Nat.mul_one]
    omega
  have hq : (seats * num + den - 1) / den < v + 1 :=
    Nat.lt_of_mul_lt_mul_left hlt
  omega

/--
  Quantitative Theorem 3 (Upper Bound on `minQuorum`):
  Whenever `num ≤ den` and `den > 0`, the required quorum never exceeds total `seats`.
-/
theorem minQuorum_le_seats (seats num den : Nat) (hden : den > 0) (hle : num ≤ den) :
    minQuorum seats num den ≤ seats := by
  apply minQuorum_minimal seats seats num den hden
  unfold meetsFraction
  exact Nat.mul_le_mul_left seats hle

/--
  Quantitative Theorem 4 (Veto Minority Impossibility Theorem):
  If an opposition bloc holds at least `vetoMinority seats num den` votes in a chamber
  of `seats` members (with `0 < den` and `num ≤ den`), no coalition of the remaining
  members can legally meet the `num / den` supermajority threshold.
-/
theorem veto_minority_blocks_amendment (yesVotes noVotes seats num den : Nat)
    (hden : den > 0) (hle : num ≤ den)
    (hcap : yesVotes + noVotes ≤ seats)
    (hveto : noVotes ≥ vetoMinority seats num den) :
    ¬ meetsFraction yesVotes seats num den := by
  intro hmeets
  have hmin := minQuorum_minimal yesVotes seats num den hden hmeets
  have hleSeats := minQuorum_le_seats seats num den hden hle
  unfold vetoMinority at hveto
  omega

/--
  Quantitative Theorem 5 (United States Art. V Full-Attendance Upper Bounds & State Ratification):
  Under ***National Prohibition Cases* (*Rhode Island v. Palmer*), 253 U.S. 350 (1920)**,
  Article V requires 2/3 of members **present** (given a quorum), not 2/3 of total seats.
  This theorem certifies the **full-attendance** thresholds and exact state ratification counts:
  - Full-attendance House 2/3 = 290 of 435; full-attendance veto minority = 146 Representatives
  - Full-attendance Senate 2/3 = 67 of 100; full-attendance veto minority = 34 Senators
  - State ratification = 38 of 50 (meets 3/4, whereas 37/50 fails); 13 States block ratification
-/
theorem us_art_v_exact_quorums :
    usSupermajority.lowerQuorum = 290 ∧
    usSupermajority.upperQuorum = 67 ∧
    vetoMinority 435 2 3 = 146 ∧
    vetoMinority 100 2 3 = 34 ∧
    meetsFraction 38 50 3 4 ∧
    ¬ meetsFraction 37 50 3 4 ∧
    50 - usSupermajority.statesRequired + 1 = 13 := by
  simp [SupermajorityRule.lowerQuorum, SupermajorityRule.upperQuorum,
    vetoMinority, minQuorum, meetsFraction, usSupermajority]

/--
  Quantitative Theorem 5b (U.S. Art. V Minimum-Quorum Present Rule — *National Prohibition Cases*,
  253 U.S. 350 (1920)):
  Under U.S. Const. Art. I § 5 (majority quorum) and *Rhode Island v. Palmer*, 253 U.S. 350 (1920)
  (2/3 of members present, assuming a quorum):
  - Minimum House quorum = 218 of 435 → 2/3 of present = 146 votes (145 fails)
  - Minimum Senate quorum = 51 of 100 → 2/3 of present = 34 votes (33 fails)
-/
theorem us_art_v_minimum_quorum_present_rule :
    simpleMajorityQuorum usSupermajority.chamberSeats = 218 ∧
    minQuorum 218 2 3 = 146 ∧
    meetsFraction 146 218 2 3 ∧
    ¬ meetsFraction 145 218 2 3 ∧
    simpleMajorityQuorum usSupermajority.upperChamberSeats = 51 ∧
    minQuorum 51 2 3 = 34 ∧
    meetsFraction 34 51 2 3 ∧
    ¬ meetsFraction 33 51 2 3 := by
  simp [simpleMajorityQuorum, minQuorum, meetsFraction, usSupermajority]

/--
  Quantitative Theorem 6 (Mexico CPEUM Art. 135 Exact Arithmetic & US Federalism Contrast):
  - Full-attendance upper bounds: Chamber of Deputies 2/3 = 334 of 500; Senate 2/3 = 86 of 128
    (note: Art. 135 requires 2/3 of *present* members given a quorum)
  - Subnational legislatures = 17 of 32 (31 States + Ciudad de México since 2016 Art. 135 reform;
    strictly exceeds 1/2, whereas 16/32 fails)
  - Mexico's federal ratification ratio (17/32 = 53.125%) is strictly lower than
    the U.S. Art. V state ratification ratio (38/50 = 76.0%).
-/
theorem mexico_art_135_exact_quorums :
    mexicoSupermajority.lowerQuorum = 334 ∧
    mexicoSupermajority.upperQuorum = 86 ∧
    mexicoSupermajority.statesRequired * 2 > mexicoSupermajority.statesTotal ∧
    ¬ (16 * 2 > mexicoSupermajority.statesTotal) ∧
    mexicoSupermajority.statesRequired * usSupermajority.statesTotal <
      usSupermajority.statesRequired * mexicoSupermajority.statesTotal := by
  simp [SupermajorityRule.lowerQuorum, SupermajorityRule.upperQuorum,
    minQuorum, mexicoSupermajority, usSupermajority]

/--
  Quantitative Theorem 7 (Brazil CF/88 Art. 60 §2° Two-Round Bicameral Arithmetic):
  - Câmara dos Deputados 3/5 quorum = 308 of 513 (veto = 206)
  - Senado Federal 3/5 quorum = 49 of 81 (veto = 33)
  - Requires 2 rounds × 2 chambers = 4 separate supermajority approvals.
-/
theorem brazil_art_60_exact_quorums :
    brazilSupermajority.lowerQuorum = 308 ∧
    brazilSupermajority.upperQuorum = 49 ∧
    vetoMinority 513 3 5 = 206 ∧
    vetoMinority 81 3 5 = 33 ∧
    brazilSupermajority.votingRounds * 2 = 4 := by
  simp [SupermajorityRule.lowerQuorum, SupermajorityRule.upperQuorum,
    vetoMinority, minQuorum, brazilSupermajority]

/--
  Quantitative Theorem 8 (Chile CPR Art. 127 & Hemispheric Supermajority Ordering):
  - Chile 4/7 quorums: 89 of 155 Deputies, 29 of 50 Senators
  - Strict hemispheric legislative fraction ordering:
    Chile (4/7 ≈ 57.1%) < Brazil (3/5 = 60.0%) < US & Mexico (2/3 ≈ 66.7%).
-/
theorem chile_art_127_and_hemispheric_ordering :
    chileSupermajority.lowerQuorum = 89 ∧
    chileSupermajority.upperQuorum = 29 ∧
    chileSupermajority.requiredNum * brazilSupermajority.requiredDen <
      brazilSupermajority.requiredNum * chileSupermajority.requiredDen ∧
    brazilSupermajority.requiredNum * usSupermajority.requiredDen <
      usSupermajority.requiredNum * brazilSupermajority.requiredDen := by
  simp [SupermajorityRule.lowerQuorum, SupermajorityRule.upperQuorum,
    minQuorum, chileSupermajority, brazilSupermajority, usSupermajority]

/--
  Quantitative Theorem 9 (Gödel Step-1 Supermajority Collapse):
  Executing `.selfAmendAmendmentRule` collapses constitutional amendment thresholds
  to simple majority and eliminates federal ratification, strictly reducing the
  required legislative coalition in both the United States (by 72 House seats and
  16 Senate seats) and Mexico (by 83 Deputies and 21 Senators).
-/
theorem godel_step1_threshold_collapse :
    HasGodelLoophole unitedStates ∧
    HasGodelLoophole mexico ∧
    usSupermajority.lowerQuorum - simpleMajorityQuorum usSupermajority.chamberSeats = 72 ∧
    usSupermajority.upperQuorum - simpleMajorityQuorum usSupermajority.upperChamberSeats = 16 ∧
    mexicoSupermajority.lowerQuorum - simpleMajorityQuorum mexicoSupermajority.chamberSeats = 83 ∧
    mexicoSupermajority.upperQuorum - simpleMajorityQuorum mexicoSupermajority.upperChamberSeats = 21 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · rw [godel_loophole_iff]; decide
  · decide
  · decide
  · decide
  · decide

/-! ============================================================================
    PART 2: Electoral-Cycle Term-Limit Temporal State Machine
    ============================================================================ -/

/--
  Temporal state of a presidential constitutional order across discrete electoral cycles.
-/
structure ElectoralState where
  country : String
  /-- Current consecutive term number of the incumbent (begins at 1). -/
  termNumber : Nat
  /-- Constitutional cap on consecutive terms (e.g., 1 for Mexico Art. 83 / El Salvador Art. 152; 2 for Colombia / Bolivia). -/
  maxConsecutiveTerms : Nat
  /-- Whether the incumbent coalition can legally amend/extend the term limit itself. -/
  incumbentCanSelfExtend : Bool
  /-- Whether a compliant/captured constitutional court can reinterpret and waive the term limit. -/
  courtCanReinterpretTermLimit : Bool
  /-- Whether the constitutional term cap has been breached (`termNumber > maxConsecutiveTerms`). -/
  termLimitBreached : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Legal/institutional transitions across an electoral cycle. -/
inductive ElectoralMove where
  /-- Normal constitutional rotation: incumbent steps down, successor begins term 1. -/
  | rotateExecutive
  /-- Incumbent wins re-election strictly within the constitutional cap. -/
  | reelectWithinLimit
  /-- Incumbent coalition uses legislative self-amendment to extend tenure beyond the cap. -/
  | selfExtendTermLimit
  /-- Captured/compliant constitutional court reinterprets the text to waive the term cap. -/
  | courtReinterpretTermLimit
  deriving DecidableEq, Repr, BEq

/-- Deterministic single-cycle transition semantics for the electoral state machine. -/
def electoralStep (s : ElectoralState) (m : ElectoralMove) : Option ElectoralState :=
  match m with
  | .rotateExecutive =>
      some { s with termNumber := 1 }
  | .reelectWithinLimit =>
      if s.termNumber < s.maxConsecutiveTerms then
        some { s with termNumber := s.termNumber + 1 }
      else
        none
  | .selfExtendTermLimit =>
      if s.incumbentCanSelfExtend then
        some { s with
          termNumber := s.termNumber + 1
          termLimitBreached := s.termLimitBreached || decide (s.termNumber ≥ s.maxConsecutiveTerms) }
      else
        none
  | .courtReinterpretTermLimit =>
      if s.courtCanReinterpretTermLimit then
        some { s with
          termNumber := s.termNumber + 1
          termLimitBreached := s.termLimitBreached || decide (s.termNumber ≥ s.maxConsecutiveTerms) }
      else
        none

/-- Execute a finite sequence of electoral-cycle moves. -/
def runElectoralTrace (s : ElectoralState) : List ElectoralMove → Option ElectoralState
  | [] => some s
  | m :: ms =>
      match electoralStep s m with
      | some s' => runElectoralTrace s' ms
      | none => none

/-- Unbounded-horizon temporal reachability across any finite number of electoral cycles. -/
inductive ElectoralReachable : ElectoralState → ElectoralState → Prop where
  | refl (s : ElectoralState) : ElectoralReachable s s
  | step {s s₁ s₂ : ElectoralState} (m : ElectoralMove) :
      electoralStep s m = some s₁ →
      ElectoralReachable s₁ s₂ →
      ElectoralReachable s s₂

/-- Quantitative Theorem 10 (Soundness of Electoral Trace Execution):
    Any valid `runElectoralTrace` witnesses `ElectoralReachable`. -/
theorem runElectoralTrace_sound (s s' : ElectoralState) (ms : List ElectoralMove)
    (h : runElectoralTrace s ms = some s') :
    ElectoralReachable s s' := by
  induction ms generalizing s with
  | nil =>
      simp [runElectoralTrace] at h
      subst h
      exact ElectoralReachable.refl s
  | cons m rest ih =>
      simp only [runElectoralTrace] at h
      cases hstep : electoralStep s m with
      | none =>
          rw [hstep] at h
          contradiction
      | some s₁ =>
          rw [hstep] at h
          exact ElectoralReachable.step m hstep (ih s₁ h)

/-- Predicate: an incumbent can reach a state exceeding `maxConsecutiveTerms` across some finite number of cycles. -/
def CanExceedTermLimit (s : ElectoralState) : Prop :=
  ∃ s', ElectoralReachable s s' ∧ (s'.termNumber > s.maxConsecutiveTerms ∨ s'.termLimitBreached = true)

/-- Inductive safety invariant for presidential term limits. -/
def TermLimitInvariant (cap : Nat) (s : ElectoralState) : Prop :=
  s.maxConsecutiveTerms = cap ∧
  1 ≤ cap ∧
  s.termNumber ≤ cap ∧
  s.termLimitBreached = false ∧
  s.incumbentCanSelfExtend = false ∧
  s.courtCanReinterpretTermLimit = false

/-- Quantitative Theorem 11 (Single-Cycle Preservation of `TermLimitInvariant`):
    When neither legislative self-extension nor judicial reinterpretation is permitted,
    every electoral transition preserves the constitutional term cap. -/
theorem termLimitInvariant_preserved {cap : Nat} {s s' : ElectoralState} {m : ElectoralMove}
    (hinv : TermLimitInvariant cap s) (hstep : electoralStep s m = some s') :
    TermLimitInvariant cap s' := by
  rcases hinv with ⟨hcap, hge1, hle, hbreach, hself, hcourt⟩
  cases m with
  | rotateExecutive =>
      simp [electoralStep] at hstep
      subst hstep
      exact ⟨hcap, hge1, hge1, hbreach, hself, hcourt⟩
  | reelectWithinLimit =>
      simp only [electoralStep] at hstep
      split at hstep
      · cases hstep
        refine ⟨hcap, hge1, ?_, hbreach, hself, hcourt⟩
        dsimp only
        omega
      · contradiction
  | selfExtendTermLimit =>
      simp [electoralStep, hself] at hstep
  | courtReinterpretTermLimit =>
      simp [electoralStep, hcourt] at hstep

/-- Quantitative Theorem 12 (Inductive Unbounded-Horizon Preservation of `TermLimitInvariant`). -/
theorem termLimitInvariant_reachable {cap : Nat} {s s' : ElectoralState}
    (hinv : TermLimitInvariant cap s) (hreach : ElectoralReachable s s') :
    TermLimitInvariant cap s' := by
  induction hreach with
  | refl _ => exact hinv
  | step _ hstep _ ih => exact ih (termLimitInvariant_preserved hinv hstep)

/--
  Quantitative Theorem 13 (Master Temporal Term-Limit Safety Theorem):
  Any constitutional order starting within its term cap (`1 ≤ termNumber ≤ maxConsecutiveTerms`)
  that blocks both legislative self-extension (`incumbentCanSelfExtend = false`) and
  judicial term-limit waiver (`courtCanReinterpretTermLimit = false`) can NEVER breach
  its term limit across ANY finite sequence of electoral cycles.
-/
theorem electoral_safety_theorem (s : ElectoralState)
    (hge1 : 1 ≤ s.maxConsecutiveTerms)
    (hle : s.termNumber ≤ s.maxConsecutiveTerms)
    (hbreach : s.termLimitBreached = false)
    (hself : s.incumbentCanSelfExtend = false)
    (hcourt : s.courtCanReinterpretTermLimit = false) :
    ¬ CanExceedTermLimit s := by
  intro ⟨s', hreach, hbad⟩
  have hinit : TermLimitInvariant s.maxConsecutiveTerms s :=
    ⟨rfl, hge1, hle, hbreach, hself, hcourt⟩
  have hsafe := termLimitInvariant_reachable hinit hreach
  rcases hsafe with ⟨_, _, hle', hbreach', _, _⟩
  rcases hbad with hgt | htr
  · omega
  · rw [hbreach'] at htr
    contradiction

/-! ============================================================================
    PART 3: Comparative Electoral Models (Mexico, Colombia, El Salvador, Bolivia)
    ============================================================================ -/

/--
  Mexico (CPEUM Art. 83 *no reelección* + Art. 135 / Oct. 2024 Art. 105/107):
  Strict 1-term limit (`maxConsecutiveTerms = 1`). Ordinary re-election is barred,
  yet Art. 135 has no cláusula pétrea and no judicial review of amendments
  (`incumbentCanSelfExtend = true`, `courtCanReinterpretTermLimit = false`).
-/
def mexicoElectoral : ElectoralState where
  country := "Mexico (CPEUM Art. 83 + Art. 135)"
  termNumber := 1
  maxConsecutiveTerms := 1
  incumbentCanSelfExtend := true
  courtCanReinterpretTermLimit := false
  termLimitBreached := false

/--
  Colombia (CP 1991 Art. 197, as amended by Acto Legislativo 02 de 2015 + Sentencia C-141/2010):
  1-term cap (`maxConsecutiveTerms = 1`, matching `Provenance35.lean`: 2015 Acto Legislativo 02
  abolished presidential re-election and entrenched the prohibition against ordinary legislative
  amendment; earlier, C-141/2010 applied the *sustitución de la Constitución* doctrine to block
  a 3rd-term referendum; `incumbentCanSelfExtend = false`, `courtCanReinterpretTermLimit = false`).
-/
def colombiaElectoral : ElectoralState where
  country := "Colombia (CP 1991 Art. 197, Acto Leg. 02/2015 + C-141/2010)"
  termNumber := 1
  maxConsecutiveTerms := 1
  incumbentCanSelfExtend := false
  courtCanReinterpretTermLimit := false
  termLimitBreached := false

/--
  El Salvador (Const. 1983 Art. 152 ord. 1° / Art. 154 / Art. 248 inc. 4 + Sept. 3, 2021 Sala Resolution 1-2021):
  Textual 1-consecutive-term cap entrenched against legislative amendment (`incumbentCanSelfExtend = false`),
  yet bypassed in 2021 after the Legislative Assembly replaced the Sala de lo Constitucional
  (`courtCanReinterpretTermLimit = true`).
-/
def elSalvadorElectoral : ElectoralState where
  country := "El Salvador (Art. 152/154 + 2021 Sala Res. 1-2021)"
  termNumber := 1
  maxConsecutiveTerms := 1
  incumbentCanSelfExtend := false
  courtCanReinterpretTermLimit := true
  termLimitBreached := false

/--
  Bolivia (Const. 2009 Art. 168 + 2016 Referendum + TCP Sentencia Constitucional Plurinacional 0084/2017):
  2-consecutive-term cap reaffirmed by the Feb. 2016 referendum (`incumbentCanSelfExtend = false`),
  yet bypassed by TCP SCP 0084/2017 invoking a "human right" to indefinite re-election
  (`courtCanReinterpretTermLimit = true`).
-/
def boliviaElectoral : ElectoralState where
  country := "Bolivia (Art. 168 + 2017 TCP SCP 0084/2017)"
  termNumber := 1
  maxConsecutiveTerms := 2
  incumbentCanSelfExtend := false
  courtCanReinterpretTermLimit := true
  termLimitBreached := false

/--
  Quantitative Theorem 14 (Mexico Art. 83 vs. Art. 135):
  Mexico's Art. 83 strictly blocks ordinary re-election (`reelectWithinLimit = none`)
  and judicial waiver (`courtReinterpretTermLimit = none`), yet Art. 135 self-amendment
  allows a supermajority coalition to breach the 1-term cap.
-/
theorem mexico_art_83_no_reelection_vs_art_135 :
    electoralStep mexicoElectoral .reelectWithinLimit = none ∧
    electoralStep mexicoElectoral .courtReinterpretTermLimit = none ∧
    CanExceedTermLimit mexicoElectoral := by
  refine ⟨rfl, rfl, ?_⟩
  let s1 : ElectoralState := { mexicoElectoral with termNumber := 2, termLimitBreached := true }
  have hrun : runElectoralTrace mexicoElectoral [.selfExtendTermLimit] = some s1 := rfl
  exact ⟨s1, runElectoralTrace_sound mexicoElectoral s1 [.selfExtendTermLimit] hrun, Or.inr rfl⟩

/--
  Quantitative Theorem 15 (Colombia Art. 197 / Acto Legislativo 02 de 2015 & C-141/2010 Term-Limit Safety):
  Under Colombia's post-2015 Art. 197 single-term prohibition (`maxConsecutiveTerms = 1`),
  ordinary re-election is barred (`reelectWithinLimit = none`) and `¬ CanExceedTermLimit colombiaElectoral`
  holds across ALL finite electoral-cycle traces.
-/
theorem colombia_c141_blocks_third_term :
    electoralStep colombiaElectoral .reelectWithinLimit = none ∧
    ¬ CanExceedTermLimit colombiaElectoral := by
  constructor
  · rfl
  · exact electoral_safety_theorem colombiaElectoral (by decide) (by decide) rfl rfl rfl

/--
  Quantitative Theorem 16 (El Salvador 2021 Sala Reinterpretation Bypass):
  Art. 152/154 blocks ordinary re-election and Art. 248 inc. 4 blocks legislative
  self-extension, yet the 2021 Sala reinterpretation (`courtReinterpretTermLimit`)
  breaches the 1-term cap in 1 step.
-/
theorem el_salvador_2021_sala_term_limit_bypass :
    electoralStep elSalvadorElectoral .reelectWithinLimit = none ∧
    electoralStep elSalvadorElectoral .selfExtendTermLimit = none ∧
    CanExceedTermLimit elSalvadorElectoral := by
  refine ⟨rfl, rfl, ?_⟩
  let s1 : ElectoralState := { elSalvadorElectoral with termNumber := 2, termLimitBreached := true }
  have hrun : runElectoralTrace elSalvadorElectoral [.courtReinterpretTermLimit] = some s1 := rfl
  exact ⟨s1, runElectoralTrace_sound elSalvadorElectoral s1 [.courtReinterpretTermLimit] hrun, Or.inr rfl⟩

private theorem electoralReachable_preserves_courtFlag {s s' : ElectoralState}
    (hreach : ElectoralReachable s s') (hflag : s.courtCanReinterpretTermLimit = true) :
    s'.courtCanReinterpretTermLimit = true := by
  induction hreach with
  | refl _ => exact hflag
  | step m hstep _ ih =>
      apply ih
      cases m with
      | rotateExecutive =>
          simp [electoralStep] at hstep; subst hstep; exact hflag
      | reelectWithinLimit =>
          simp only [electoralStep] at hstep
          split at hstep
          · cases hstep; exact hflag
          · contradiction
      | selfExtendTermLimit =>
          simp only [electoralStep] at hstep
          split at hstep
          · cases hstep; exact hflag
          · contradiction
      | courtReinterpretTermLimit =>
          simp only [electoralStep] at hstep
          split at hstep
          · cases hstep; exact hflag
          · contradiction

/--
  Quantitative Theorem 17 (Bolivia 2017 TCP Indefinite Re-Election):
  Bolivia's Art. 168 permits a 2nd term via `reelectWithinLimit` and blocks legislative
  self-extension (`selfExtendTermLimit = none`), yet TCP SCP 0084/2017 enables a 3rd term
  — and by induction, arbitrary `k + 1` consecutive terms (`∀ k, ∃ s', termNumber = k + 1`).
-/
theorem bolivia_2017_tcp_indefinite_reelection :
    electoralStep boliviaElectoral .selfExtendTermLimit = none ∧
    CanExceedTermLimit boliviaElectoral ∧
    (∀ k : Nat, ∃ s', ElectoralReachable boliviaElectoral s' ∧ s'.termNumber = k + 1) := by
  refine ⟨rfl, ?_, ?_⟩
  · let s3 : ElectoralState := { boliviaElectoral with termNumber := 3, termLimitBreached := true }
    have hrun : runElectoralTrace boliviaElectoral
        [.reelectWithinLimit, .courtReinterpretTermLimit] = some s3 := rfl
    exact ⟨s3, runElectoralTrace_sound boliviaElectoral s3
      [.reelectWithinLimit, .courtReinterpretTermLimit] hrun, Or.inr rfl⟩
  · intro k
    induction k with
    | zero =>
        exact ⟨boliviaElectoral, ElectoralReachable.refl _, rfl⟩
    | succ n ih =>
        rcases ih with ⟨sn, hreach, hterm⟩
        have hcourt : sn.courtCanReinterpretTermLimit = true :=
          electoralReachable_preserves_courtFlag hreach rfl
        let sn' : ElectoralState :=
          { sn with
            termNumber := sn.termNumber + 1
            termLimitBreached := sn.termLimitBreached || decide (sn.termNumber ≥ sn.maxConsecutiveTerms) }
        have hstep : electoralStep sn .courtReinterpretTermLimit = some sn' := by
          simp [electoralStep, hcourt, sn']
        have hreach' : ElectoralReachable boliviaElectoral sn' := by
          have htrans : ∀ {a b c : ElectoralState},
              ElectoralReachable a b → ElectoralReachable b c → ElectoralReachable a c := by
            intro a b c hab hbc
            induction hab with
            | refl _ => exact hbc
            | step m hs _ ihab => exact ElectoralReachable.step m hs (ihab hbc)
          exact htrans hreach (ElectoralReachable.step .courtReinterpretTermLimit hstep (ElectoralReachable.refl _))
        exact ⟨sn', hreach', by simp [sn', hterm]⟩

/--
  Quantitative Theorem 18 (Four-Country Comparative Term-Limit Synthesis):
  Contrasts the three distinct failure/safety regimes across Mexico (legislative self-amendment),
  Colombia (unboundedly safe via C-141/2010), El Salvador (court reinterpretation of 1-term cap),
  and Bolivia (court reinterpretation of 2-term cap).
-/
theorem comparative_term_limit_quad_synthesis :
    CanExceedTermLimit mexicoElectoral ∧
    ¬ CanExceedTermLimit colombiaElectoral ∧
    CanExceedTermLimit elSalvadorElectoral ∧
    CanExceedTermLimit boliviaElectoral :=
  ⟨mexico_art_83_no_reelection_vs_art_135.2.2,
   colombia_c141_blocks_third_term.2,
   el_salvador_2021_sala_term_limit_bypass.2.2,
   bolivia_2017_tcp_indefinite_reelection.2.1⟩

end GodelAmericas
