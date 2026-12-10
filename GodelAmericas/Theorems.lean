/-
  GodelAmericas/Theorems.lean
  16 kernel-verified comparative constitutional theorems across the Americas.
  Zero Mathlib, zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Kernel
import GodelAmericas.Americas

namespace GodelAmericas

/-- Theorem 1: Kurt Gödel's 1947 Article V Loophole holds constructively for the United States. -/
theorem us_has_godel_loophole : HasGodelLoophole unitedStates := by
  rw [godel_loophole_iff]
  decide

/-- Theorem 2: The U.S. Constitution also admits 1-step direct supermajority capture under Art. V. -/
theorem us_one_step_capture : CanReachAutocracyIn 1 unitedStates := by
  rw [one_step_capture_iff]
  decide

/--
  Theorem 3: Mexico (CPEUM Art. 135 + Oct. 2024 Art. 105/107 "supremacía constitucional" reform)
  admits Gödel's 2-step self-amendment loophole.
-/
theorem mexico_has_godel_loophole : HasGodelLoophole mexico := by
  rw [godel_loophole_iff]
  decide

/-- Theorem 4: Mexico admits 1-step direct constitutional capture under Art. 135 + Art. 105/107. -/
theorem mexico_one_step_capture : CanReachAutocracyIn 1 mexico := by
  rw [one_step_capture_iff]
  decide

/--
  Theorem 5: Under prevailing STF doctrine (self-entrenched Art. 60 §4° + judicial review +
  2/3 Senate removal), Brazil's CF/88 is formally safe against autocracy across ALL finite traces.
-/
theorem brazil_safe_against_autocracy : ¬ CanReachAutocracy brazil :=
  constitutional_safety_theorem brazil rfl rfl rfl (by decide)

/-- Theorem 6: Brazil's CF/88 Art. 60 §4° (as interpreted by the STF) blocks Gödel's Loophole. -/
theorem brazil_no_godel_loophole : ¬ HasGodelLoophole brazil := by
  rw [godel_loophole_iff]
  decide

/--
  Theorem 7 (Formal Art. 60 §4° Double-Revision / "Dupla Revisão" Test):
  If Brazil's Art. 60 §4° were NOT itself self-entrenched and lacked judicial review
  (`brazilDoubleRevision`), then even though the cláusulas pétreas still block 1-step capture,
  a 2-step Gödel self-amendment transition immediately opens!
-/
theorem brazil_double_revision_opens_godel_loophole :
    HasGodelLoophole brazilDoubleRevision ∧
    ¬ CanReachAutocracyIn 1 brazilDoubleRevision ∧
    CanReachAutocracyIn 2 brazilDoubleRevision := by
  have hgodel : HasGodelLoophole brazilDoubleRevision := by
    rw [godel_loophole_iff]
    decide
  have hno1 : ¬ CanReachAutocracyIn 1 brazilDoubleRevision := by
    rw [one_step_capture_iff]
    decide
  exact ⟨hgodel, hno1, godelLoophole_implies_twoStepAutocracy hgodel⟩

/--
  Theorem 8: Colombia's 1991 Constitution + Constitutional Court substitution doctrine
  (C-551/2003, C-141/2010) achieves unbounded-horizon safety against legal autocracy.
-/
theorem colombia_safe_against_autocracy : ¬ CanReachAutocracy colombia :=
  constitutional_safety_theorem colombia rfl rfl rfl (by decide)

/-- Theorem 9: Chile's CPR (Art. 127–129) admits both Gödel's 2-step loophole and 1-step capture. -/
theorem chile_has_godel_loophole_and_one_step :
    HasGodelLoophole chile ∧ CanReachAutocracyIn 1 chile := by
  constructor
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide

/--
  Theorem 10: Argentina's CN exhibits dual constitutional vulnerability — Gödel's loophole via
  Art. 30 ("en el todo o en cualquiera de sus partes") AND unilateral executive emergency rule
  via Art. 99 inc. 3 DNU (Law 26.122).
-/
theorem argentina_dual_vulnerability :
    HasGodelLoophole argentina ∧ HasUnilateralEmergencyPathway argentina := by
  constructor
  · rw [godel_loophole_iff]; decide
  · refine ⟨{ cfg := argentina
              isAutocracy := false
              courtCaptured := false
              emergencyRule := true
              rightsSuspended := false }, rfl, rfl⟩

/--
  Theorem 11: El Salvador (Const. 1983 Art. 248 + Art. 152/154 + 2021 Sala de lo Constitucional)
  blocks 1-step capture and classic Gödel self-amendment via its textual cláusula pétrea,
  YET admits a 2-step court-capture bypass that neutralizes entrenchment and reaches autocracy
  in 3 legal steps.
-/
theorem el_salvador_court_capture_pathway :
    ¬ HasGodelLoophole elSalvador ∧
    ¬ CanReachAutocracyIn 1 elSalvador ∧
    HasCourtCaptureBypass elSalvador ∧
    CanReachAutocracyIn 3 elSalvador := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide
  · refine ⟨{ cfg := { elSalvador with
                hasEntrenchmentClause := false
                hasTermLimitEntrenchment := false }
              isAutocracy := false
              courtCaptured := true
              emergencyRule := false
              rightsSuspended := false }, rfl, rfl, rfl⟩
  · let trace3 : List LegalMove :=
      [.captureCourt, .reinterpretEntrenchment, .directConstitutionalCapture]
    let target : ConstState :=
      { cfg := { elSalvador with
          hasEntrenchmentClause := false
          hasTermLimitEntrenchment := false }
        isAutocracy := true
        courtCaptured := true
        emergencyRule := false
        rightsSuspended := false }
    have hrun : runTrace (initialState elSalvador) trace3 = some target := rfl
    exact ⟨target, runTrace_sound (initialState elSalvador) target trace3 hrun, rfl⟩

/--
  Theorem 12: Canada (Constitution Act, 1982 s. 38–49 + s. 33) closes Gödel's Loophole
  completely via s. 41(e) unanimity and achieves unbounded safety against full autocracy,
  YET exposes a distinct 1-step Charter rights-suspension pathway via s. 33 Notwithstanding Clause.
-/
theorem canada_godel_safe_but_notwithstanding_exposed :
    ¬ CanReachAutocracy canada ∧
    ¬ HasGodelLoophole canada ∧
    HasNotwithstandingPathway canada := by
  refine ⟨constitutional_safety_theorem canada rfl rfl rfl (by decide), ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · refine ⟨{ cfg := canada
              isAutocracy := false
              courtCaptured := false
              emergencyRule := false
              rightsSuspended := true }, rfl, rfl⟩

/--
  Theorem 13 (Comparative: US Art. V vs. Mexico Art. 135):
  Both the US and Mexico admit 1-step direct capture and 2-step Gödel self-amendment,
  while Mexico additionally grants constitutional emergency decree authority (Art. 29).
-/
theorem us_vs_mexico_comparison :
    HasGodelLoophole unitedStates ∧
    HasGodelLoophole mexico ∧
    CanReachAutocracyIn 1 unitedStates ∧
    CanReachAutocracyIn 1 mexico ∧
    mexico.hasExecutiveEmergencyDecree = true ∧
    unitedStates.hasExecutiveEmergencyDecree = false :=
  ⟨us_has_godel_loophole, mexico_has_godel_loophole,
   us_one_step_capture, mexico_one_step_capture, rfl, rfl⟩

/--
  Theorem 14 (Comparative: US Art. V vs. Brazil CF/88 Art. 60 §4°):
  Whereas US Art. V admits Gödel's Loophole and legal autocracy, Brazil's self-entrenched
  cláusulas pétreas formally block both.
-/
theorem us_vs_brazil_entrenchment_asymmetry :
    HasGodelLoophole unitedStates ∧
    CanReachAutocracy unitedStates ∧
    ¬ HasGodelLoophole brazil ∧
    ¬ CanReachAutocracy brazil :=
  ⟨us_has_godel_loophole,
   godelLoophole_implies_canReachAutocracy us_has_godel_loophole,
   brazil_no_godel_loophole,
   brazil_safe_against_autocracy⟩

/--
  Theorem 15 (Comparative: Brazil CF/88 vs. Canada Constitution Act 1982 s. 33):
  Both Brazil and Canada are formally immune to legal autocracy, yet Canada's s. 33
  Notwithstanding Clause creates a 1-step legislative rights-override absent in Brazil.
-/
theorem brazil_vs_canada_s33_contrast :
    ¬ CanReachAutocracy brazil ∧
    ¬ CanReachAutocracy canada ∧
    ¬ HasNotwithstandingPathway brazil ∧
    HasNotwithstandingPathway canada := by
  refine ⟨brazil_safe_against_autocracy, canada_godel_safe_but_notwithstanding_exposed.1, ?_,
          canada_godel_safe_but_notwithstanding_exposed.2.2⟩
  intro ⟨s', hstep, _⟩
  simp [step, initialState, brazil] at hstep

/--
  Theorem 16 (Hemispheric Census):
  Across the 8 modeled Constitutions of the Americas, exactly 4 admit Gödel's classic
  2-step self-amendment loophole (United States, Mexico, Chile, Argentina) and 4 block it
  (Brazil, Colombia, El Salvador, Canada).
-/
theorem americas_godel_census :
    americasCatalog.length = 8 ∧
    (americasCatalog.filter (fun c => c.entrenchmentIsSelfAmendable && !c.hasAmendmentJudicialReview)).length = 4 := by
  decide

end GodelAmericas
