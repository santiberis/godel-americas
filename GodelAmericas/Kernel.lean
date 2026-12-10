/-
  GodelAmericas/Kernel.lean
  Formal constitutional state machine modeling Kurt Gödel's 1947 Loophole
  and comparative legal pathways to autocracy across the Americas.

  Zero external dependencies (pure Lean 4 core). Zero `sorry`, zero `native_decide`.
-/

namespace GodelAmericas

/-- Supermajority or voting threshold required for constitutional actions. -/
inductive Threshold where
  | simpleMajority
  | absoluteMajority
  | fourSevenths
  | threeFifths
  | twoThirds
  | twoThirdsPlusStates
  | threeQuarters
  | unanimous
  deriving DecidableEq, Repr, BEq

/-- Scope of executive pardon / clemency authority. -/
inductive PardonScope where
  | none
  | limited
  | broad
  | unrestricted
  deriving DecidableEq, Repr, BEq

/--
  Formal structural model of a national constitution's amendment, entrenchment,
  emergency, judicial-removal, and rights-override architecture.
-/
structure Constitution where
  /-- Country name and primary constitutional instrument. -/
  country : String
  /-- Voting threshold required to amend the constitution. -/
  amendmentThreshold : Threshold
  /-- Whether the constitution has an explicit or judicial entrenchment clause (cláusula pétrea). -/
  hasEntrenchmentClause : Bool
  /--
    Gödel's 1947 Article V insight: whether the amendment rule / entrenchment clause
    itself can be amended via the constitution's own amendment procedure.
  -/
  entrenchmentIsSelfAmendable : Bool
  /-- Whether the executive holds constitutional emergency decree authority. -/
  hasExecutiveEmergencyDecree : Bool
  /-- Whether executive emergency decrees require affirmative legislative approval. -/
  emergencyRequiresLegislativeApproval : Bool
  /-- Whether presidential term limits are entrenched against ordinary amendment. -/
  hasTermLimitEntrenchment : Bool
  /-- Threshold required to remove constitutional/supreme court judges. -/
  judicialRemovalThreshold : Threshold
  /-- Scope of presidential pardon power. -/
  presidentialPardonScope : PardonScope
  /-- Whether a constitutional court can invalidate substantive constitutional amendments. -/
  hasAmendmentJudicialReview : Bool
  /-- Whether the legislature has a constitutional rights-override clause (e.g., Canada s. 33). -/
  hasNotwithstandingOverride : Bool
  deriving DecidableEq, Repr, BEq

/-- Runtime state of a constitutional order in the transition system. -/
structure ConstState where
  cfg : Constitution
  isAutocracy : Bool := false
  courtCaptured : Bool := false
  emergencyRule : Bool := false
  rightsSuspended : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Initial democratic constitutional state induced by a `Constitution`. -/
def initialState (c : Constitution) : ConstState :=
  { cfg := c
    isAutocracy := false
    courtCaptured := false
    emergencyRule := false
    rightsSuspended := false }

/--
  Formally permitted legal/institutional transitions within a constitutional order.
-/
inductive LegalMove where
  /--
    Gödel's 1947 self-amendment move: amend the amendment/entrenchment clause itself
    to strip entrenchment and lower the amendment threshold to a simple majority.
  -/
  | selfAmendAmendmentRule
  /-- Enact autocratic concentration of power once entrenchment is gone and threshold is simple majority. -/
  | enactAutocracy
  /-- 1-step supermajority constitutional amendment directly establishing autocracy when unentrenched. -/
  | directConstitutionalCapture
  /-- Legislative capture/replacement of constitutional judges under a low removal threshold. -/
  | captureCourt
  /-- Captured constitutional court reinterprets and neutralizes an entrenched clause (cláusula pétrea). -/
  | reinterpretEntrenchment
  /-- Executive governs by emergency decree without affirmative legislative approval. -/
  | issueUnilateralEmergencyDecree
  /-- Legislature suspends fundamental rights via a notwithstanding override without amending the text. -/
  | invokeNotwithstanding
  deriving DecidableEq, Repr, BEq

/-- Deterministic single-step transition semantics for the constitutional state machine. -/
def step (s : ConstState) (m : LegalMove) : Option ConstState :=
  match m with
  | .selfAmendAmendmentRule =>
      if s.cfg.entrenchmentIsSelfAmendable && (!s.cfg.hasAmendmentJudicialReview || s.courtCaptured) then
        some { s with
          cfg := { s.cfg with
            amendmentThreshold := .simpleMajority
            hasEntrenchmentClause := false
            entrenchmentIsSelfAmendable := true
            hasTermLimitEntrenchment := false
          }
        }
      else
        none
  | .enactAutocracy =>
      if (!s.cfg.hasEntrenchmentClause &&
         (!s.cfg.hasAmendmentJudicialReview || s.courtCaptured)) ∧
         s.cfg.amendmentThreshold = .simpleMajority then
        some { s with isAutocracy := true }
      else
        none
  | .directConstitutionalCapture =>
      if !s.cfg.hasEntrenchmentClause && (!s.cfg.hasAmendmentJudicialReview || s.courtCaptured) then
        some { s with isAutocracy := true }
      else
        none
  | .captureCourt =>
      if s.cfg.judicialRemovalThreshold = .simpleMajority then
        some { s with courtCaptured := true }
      else
        none
  | .reinterpretEntrenchment =>
      if s.courtCaptured && s.cfg.hasAmendmentJudicialReview then
        some { s with
          cfg := { s.cfg with
            hasEntrenchmentClause := false
            hasTermLimitEntrenchment := false
          }
        }
      else
        none
  | .issueUnilateralEmergencyDecree =>
      if s.cfg.hasExecutiveEmergencyDecree && !s.cfg.emergencyRequiresLegislativeApproval then
        some { s with emergencyRule := true }
      else
        none
  | .invokeNotwithstanding =>
      if s.cfg.hasNotwithstandingOverride then
        some { s with rightsSuspended := true }
      else
        none

/-- Execute a finite sequence of legal moves. -/
def runTrace (s : ConstState) : List LegalMove → Option ConstState
  | [] => some s
  | m :: ms =>
      match step s m with
      | some s' => runTrace s' ms
      | none => none

/-- Inductive reachability relation in exact `n` legal steps. -/
inductive ReachableIn : Nat → ConstState → ConstState → Prop where
  | zero (s : ConstState) : ReachableIn 0 s s
  | succ {n : Nat} {s s₁ s₂ : ConstState} (m : LegalMove) :
      step s m = some s₁ →
      ReachableIn n s₁ s₂ →
      ReachableIn (n + 1) s s₂

/-- Unbounded-horizon reachability relation across any finite number of legal steps. -/
inductive Reachable : ConstState → ConstState → Prop where
  | refl (s : ConstState) : Reachable s s
  | step {s s₁ s₂ : ConstState} (m : LegalMove) :
      step s m = some s₁ →
      Reachable s₁ s₂ →
      Reachable s s₂

/-- Kernel-verified soundness: any valid `runTrace` witnesses exact-step `ReachableIn`. -/
theorem runTrace_sound (s s' : ConstState) (ms : List LegalMove)
    (h : runTrace s ms = some s') :
    ReachableIn ms.length s s' := by
  induction ms generalizing s with
  | nil =>
      simp [runTrace] at h
      subst h
      exact ReachableIn.zero s
  | cons m rest ih =>
      simp only [runTrace] at h
      cases hstep : step s m with
      | none =>
          rw [hstep] at h
          contradiction
      | some s₁ =>
          rw [hstep] at h
          exact ReachableIn.succ m hstep (ih s₁ h)

/-- Exact-step reachability implies unbounded reachability. -/
theorem reachableIn_implies_reachable {n : Nat} {s s' : ConstState}
    (h : ReachableIn n s s') : Reachable s s' := by
  induction h with
  | zero s => exact Reachable.refl s
  | succ m hstep _ ih => exact Reachable.step m hstep ih

/-- A constitution can legally reach autocracy in some finite sequence of moves. -/
def CanReachAutocracy (c : Constitution) : Prop :=
  ∃ s', Reachable (initialState c) s' ∧ s'.isAutocracy = true

/-- A constitution can legally reach autocracy in exactly `n` legal moves. -/
def CanReachAutocracyIn (n : Nat) (c : Constitution) : Prop :=
  ∃ s', ReachableIn n (initialState c) s' ∧ s'.isAutocracy = true

/-- The canonical 2-step Gödel (1947) self-amendment trace. -/
def godelTrace : List LegalMove :=
  [.selfAmendAmendmentRule, .enactAutocracy]

/--
  Formal predicate for Gödel's Loophole: the 2-step self-amendment trace
  `[selfAmendAmendmentRule, enactAutocracy]` legally transforms `c` into autocracy.
-/
def HasGodelLoophole (c : Constitution) : Prop :=
  ∃ s', runTrace (initialState c) godelTrace = some s' ∧ s'.isAutocracy = true

/-- Formal predicate for the 2-step court-capture entrenchment bypass (e.g., El Salvador 2021). -/
def courtCaptureBypassTrace : List LegalMove :=
  [.captureCourt, .reinterpretEntrenchment]

def HasCourtCaptureBypass (c : Constitution) : Prop :=
  ∃ s', runTrace (initialState c) courtCaptureBypassTrace = some s' ∧
        s'.cfg.hasEntrenchmentClause = false ∧
        s'.cfg.hasTermLimitEntrenchment = false

/-- Formal predicate for unilateral executive emergency rule without affirmative legislative approval. -/
def HasUnilateralEmergencyPathway (c : Constitution) : Prop :=
  ∃ s', step (initialState c) .issueUnilateralEmergencyDecree = some s' ∧
        s'.emergencyRule = true

/-- Formal predicate for legislative suspension of constitutional rights without amendment (e.g., s. 33). -/
def HasNotwithstandingPathway (c : Constitution) : Prop :=
  ∃ s', step (initialState c) .invokeNotwithstanding = some s' ∧
        s'.rightsSuspended = true

/-- Soundness of Gödel's Loophole: if `HasGodelLoophole c`, autocracy is reachable in 2 steps. -/
theorem godelLoophole_implies_twoStepAutocracy {c : Constitution}
    (h : HasGodelLoophole c) : CanReachAutocracyIn 2 c := by
  rcases h with ⟨s', hrun, haut⟩
  exact ⟨s', runTrace_sound (initialState c) s' godelTrace hrun, haut⟩

/-- Soundness of Gödel's Loophole: if `HasGodelLoophole c`, autocracy is reachable. -/
theorem godelLoophole_implies_canReachAutocracy {c : Constitution}
    (h : HasGodelLoophole c) : CanReachAutocracy c := by
  rcases godelLoophole_implies_twoStepAutocracy h with ⟨s', hreach, haut⟩
  exact ⟨s', reachableIn_implies_reachable hreach, haut⟩

/--
  Complete kernel-verified characterization of Gödel's 1947 Loophole:
  A constitution admits the 2-step self-amendment loophole if and only if
  its amendment/entrenchment rule is self-amendable AND there is no substantive
  judicial review of constitutional amendments.
-/
theorem godel_loophole_iff (c : Constitution) :
    HasGodelLoophole c ↔
      (c.entrenchmentIsSelfAmendable = true ∧ c.hasAmendmentJudicialReview = false) := by
  constructor
  · intro ⟨s', hrun, _⟩
    unfold godelTrace runTrace step initialState at hrun
    cases hself : c.entrenchmentIsSelfAmendable <;>
    cases hrev : c.hasAmendmentJudicialReview <;>
    simp [hself, hrev] at hrun
    exact ⟨rfl, rfl⟩
  · intro ⟨hself, hrev⟩
    refine ⟨{ cfg := { c with
                amendmentThreshold := .simpleMajority
                hasEntrenchmentClause := false
                entrenchmentIsSelfAmendable := true
                hasTermLimitEntrenchment := false }
              isAutocracy := true
              courtCaptured := false
              emergencyRule := false
              rightsSuspended := false }, ?_, rfl⟩
    simp [godelTrace, runTrace, step, initialState, hself, hrev]

/--
  Complete kernel-verified characterization of 1-step direct legal capture:
  Autocracy is reachable in 1 legal step if and only if there is no entrenchment
  clause AND no judicial review of constitutional amendments.
-/
theorem one_step_capture_iff (c : Constitution) :
    CanReachAutocracyIn 1 c ↔
      (c.hasEntrenchmentClause = false ∧ c.hasAmendmentJudicialReview = false) := by
  constructor
  · intro ⟨s', hreach, haut⟩
    cases hreach with
    | succ m hstep hrest =>
        cases hrest with
        | zero _ =>
            cases m with
            | selfAmendAmendmentRule =>
                simp [step, initialState] at hstep
                rcases hstep with ⟨_, rfl⟩
                simp at haut
            | enactAutocracy =>
                simp [step, initialState] at hstep
                exact ⟨hstep.1.1.1, hstep.1.1.2⟩
            | directConstitutionalCapture =>
                simp [step, initialState] at hstep
                exact ⟨hstep.1.1, hstep.1.2⟩
            | captureCourt =>
                simp only [step, initialState] at hstep
                by_cases h : c.judicialRemovalThreshold = .simpleMajority
                · simp [h] at hstep; subst hstep; simp at haut
                · simp [h] at hstep
            | reinterpretEntrenchment =>
                simp [step, initialState] at hstep
            | issueUnilateralEmergencyDecree =>
                simp [step, initialState] at hstep
                rcases hstep with ⟨_, rfl⟩
                simp at haut
            | invokeNotwithstanding =>
                simp only [step, initialState] at hstep
                by_cases h : c.hasNotwithstandingOverride = true
                · simp [h] at hstep; subst hstep; simp at haut
                · simp [h] at hstep
  · intro ⟨hent, hrev⟩
    let target : ConstState :=
      { cfg := c
        isAutocracy := true
        courtCaptured := false
        emergencyRule := false
        rightsSuspended := false }
    refine ⟨target, ?_, rfl⟩
    apply ReachableIn.succ .directConstitutionalCapture (s₁ := target)
    · simp [step, initialState, target, hent, hrev]
    · exact ReachableIn.zero target

/--
  Inductive safety invariant: a constitutional state with a non-self-amendable
  cláusula pétrea, substantive judicial review of amendments, and supermajority
  protection against judicial removal can NEVER transition into autocracy.
-/
def SafeInvariant (s : ConstState) : Prop :=
  s.isAutocracy = false ∧
  s.courtCaptured = false ∧
  s.cfg.hasEntrenchmentClause = true ∧
  s.cfg.entrenchmentIsSelfAmendable = false ∧
  s.cfg.hasAmendmentJudicialReview = true ∧
  s.cfg.judicialRemovalThreshold ≠ .simpleMajority

/-- Every legal move in the constitutional transition system preserves `SafeInvariant`. -/
theorem safeInvariant_preserved {s s' : ConstState} {m : LegalMove}
    (hinv : SafeInvariant s) (hstep : step s m = some s') :
    SafeInvariant s' := by
  rcases hinv with ⟨haut, hcourt, hent, hself, hrev, hjud⟩
  cases m with
  | selfAmendAmendmentRule =>
      simp [step, hself] at hstep
  | enactAutocracy =>
      simp [step, hent] at hstep
  | directConstitutionalCapture =>
      simp [step, hent] at hstep
  | captureCourt =>
      simp [step, hjud] at hstep
  | reinterpretEntrenchment =>
      simp [step, hcourt] at hstep
  | issueUnilateralEmergencyDecree =>
      simp only [step] at hstep
      split at hstep
      · cases hstep
        exact ⟨haut, hcourt, hent, hself, hrev, hjud⟩
      · contradiction
  | invokeNotwithstanding =>
      simp only [step] at hstep
      split at hstep
      · cases hstep
        exact ⟨haut, hcourt, hent, hself, hrev, hjud⟩
      · contradiction

/-- Inductive preservation of `SafeInvariant` across arbitrary finite traces. -/
theorem safeInvariant_reachable {s s' : ConstState}
    (hinv : SafeInvariant s) (hreach : Reachable s s') :
    SafeInvariant s' := by
  induction hreach with
  | refl _ => exact hinv
  | step _ hstep _ ih => exact ih (safeInvariant_preserved hinv hstep)

/--
  Master Unbounded-Horizon Constitutional Safety Theorem:
  Any constitution with a non-self-amendable entrenchment clause, substantive judicial
  review of amendments, and non-simple-majority judicial removal is formally immune
  to autocracy across ALL finite sequences of legal moves.
-/
theorem constitutional_safety_theorem (c : Constitution)
    (hent : c.hasEntrenchmentClause = true)
    (hself : c.entrenchmentIsSelfAmendable = false)
    (hrev : c.hasAmendmentJudicialReview = true)
    (hjud : c.judicialRemovalThreshold ≠ .simpleMajority) :
    ¬ CanReachAutocracy c := by
  intro ⟨s', hreach, haut⟩
  have hinit : SafeInvariant (initialState c) :=
    ⟨rfl, rfl, hent, hself, hrev, hjud⟩
  have hsafe := safeInvariant_reachable hinit hreach
  rw [hsafe.1] at haut
  contradiction

end GodelAmericas
