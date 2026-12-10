/-
  GodelAmericas/TheoremsExtended.lean
  v0.2 kernel-verified individual, comparative, and 16-country hemispheric census
  theorems across the expanded Americas catalog.
  Zero Mathlib, zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Kernel
import GodelAmericas.Americas
import GodelAmericas.Theorems
import GodelAmericas.AmericasExtended

namespace GodelAmericas

/--
  Theorem 17: Peru (Const. 1993 Art. 206 + Art. 137) exhibits dual constitutional
  vulnerability — classic 2-step Gödel self-amendment + 1-step direct capture via Art. 206,
  AND unilateral executive emergency decree power via Art. 137.
-/
theorem peru_dual_vulnerability :
    HasGodelLoophole peru ∧
    CanReachAutocracyIn 1 peru ∧
    HasUnilateralEmergencyPathway peru := by
  refine ⟨?_, ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide
  · refine ⟨{ cfg := peru
              isAutocracy := false
              courtCaptured := false
              emergencyRule := true
              rightsSuspended := false }, rfl, rfl⟩

/--
  Theorem 18: Uruguay (Const. 1967 Art. 331) admits Gödel's 2-step loophole and 1-step
  direct capture ("total o parcialmente"), while uniquely withholding unilateral presidential
  pardon authority (Art. 85 ord. 14).
-/
theorem uruguay_godel_loophole_no_pardon :
    HasGodelLoophole uruguay ∧
    CanReachAutocracyIn 1 uruguay ∧
    uruguay.presidentialPardonScope = .none := by
  refine ⟨?_, ?_, rfl⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide

/--
  Theorem 19: Costa Rica (Const. 1949 Art. 195–196 + Sala IV doctrine) achieves
  unbounded-horizon formal safety against legal autocracy and blocks Gödel's Loophole.
-/
theorem costa_rica_safe_against_autocracy :
    ¬ CanReachAutocracy costaRica ∧ ¬ HasGodelLoophole costaRica := by
  refine ⟨constitutional_safety_theorem costaRica rfl rfl rfl (by decide), ?_⟩
  rw [godel_loophole_iff]; decide

/--
  Theorem 20: Panama (Const. 1972 Art. 313–314 + Art. 55) admits Gödel's Loophole,
  1-step direct capture, and unilateral executive emergency decrees (Art. 55).
-/
theorem panama_dual_vulnerability :
    HasGodelLoophole panama ∧
    CanReachAutocracyIn 1 panama ∧
    HasUnilateralEmergencyPathway panama := by
  refine ⟨?_, ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide
  · refine ⟨{ cfg := panama
              isAutocracy := false
              courtCaptured := false
              emergencyRule := true
              rightsSuspended := false }, rfl, rfl⟩

/--
  Theorem 21: Ecuador (Const. 2008 Art. 441–444 + Art. 431) is formally safe against
  amendment-based autocracy via tiered entrenchment and mandatory Corte Constitucional
  prior review (Art. 443), YET exposes a 1-step unilateral executive emergency decree
  pathway under Art. 164–166.
-/
theorem ecuador_safe_from_amendment_but_emergency_exposed :
    ¬ CanReachAutocracy ecuador ∧
    ¬ HasGodelLoophole ecuador ∧
    HasUnilateralEmergencyPathway ecuador := by
  refine ⟨constitutional_safety_theorem ecuador rfl rfl rfl (by decide), ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · refine ⟨{ cfg := ecuador
              isAutocracy := false
              courtCaptured := false
              emergencyRule := true
              rightsSuspended := false }, rfl, rfl⟩

/--
  Theorem 22: Paraguay (Const. 1992 Art. 289–290) admits Gödel's 2-step loophole and
  1-step direct capture through the unconstrained Art. 289 Reforma pathway.
-/
theorem paraguay_has_godel_loophole_and_one_step :
    HasGodelLoophole paraguay ∧ CanReachAutocracyIn 1 paraguay := by
  constructor
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide

/--
  Theorem 23: Dominican Republic (Const. 2015 Art. 268–272 explicit cláusula pétrea)
  achieves unbounded-horizon formal safety against legal autocracy, blocks Gödel's Loophole,
  and protects presidential term limits.
-/
theorem dominican_republic_clausula_petrea_safe :
    ¬ CanReachAutocracy dominicanRepublic ∧
    ¬ HasGodelLoophole dominicanRepublic ∧
    dominicanRepublic.hasTermLimitEntrenchment = true := by
  refine ⟨constitutional_safety_theorem dominicanRepublic rfl rfl rfl (by decide), ?_, rfl⟩
  rw [godel_loophole_iff]; decide

/--
  Theorem 24: Bolivia (Const. 2009 Art. 411 + Art. 168 + 2017 TCP) blocks 1-step capture
  and classic Gödel self-amendment via Art. 411.I entrenchment, YET admits the 2-step
  court-capture bypass neutralizing entrenchment and reaches autocracy in 3 legal steps.
-/
theorem bolivia_court_capture_pathway :
    ¬ HasGodelLoophole bolivia ∧
    ¬ CanReachAutocracyIn 1 bolivia ∧
    HasCourtCaptureBypass bolivia ∧
    CanReachAutocracyIn 3 bolivia := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide
  · refine ⟨{ cfg := { bolivia with
                hasEntrenchmentClause := false
                hasTermLimitEntrenchment := false }
              isAutocracy := false
              courtCaptured := true
              emergencyRule := false
              rightsSuspended := false }, rfl, rfl, rfl⟩
  · let trace3 : List LegalMove :=
      [.captureCourt, .reinterpretEntrenchment, .directConstitutionalCapture]
    let target : ConstState :=
      { cfg := { bolivia with
          hasEntrenchmentClause := false
          hasTermLimitEntrenchment := false }
        isAutocracy := true
        courtCaptured := true
        emergencyRule := false
        rightsSuspended := false }
    have hrun : runTrace (initialState bolivia) trace3 = some target := rfl
    exact ⟨target, runTrace_sound (initialState bolivia) target trace3 hrun, rfl⟩

/--
  Theorem 25 (Comparative: El Salvador 2021 vs. Bolivia 2017):
  Both El Salvador and Bolivia block Gödel's classic self-amendment loophole through
  entrenchment, yet share the exact same 3-step court-capture bypass pathway.
-/
theorem el_salvador_bolivia_court_capture_parallel :
    ¬ HasGodelLoophole elSalvador ∧
    ¬ HasGodelLoophole bolivia ∧
    HasCourtCaptureBypass elSalvador ∧
    HasCourtCaptureBypass bolivia ∧
    CanReachAutocracyIn 3 elSalvador ∧
    CanReachAutocracyIn 3 bolivia :=
  ⟨el_salvador_court_capture_pathway.1,
   bolivia_court_capture_pathway.1,
   el_salvador_court_capture_pathway.2.2.1,
   bolivia_court_capture_pathway.2.2.1,
   el_salvador_court_capture_pathway.2.2.2,
   bolivia_court_capture_pathway.2.2.2⟩

/--
  Theorem 26 (16-Country Hemispheric Census):
  Across all 16 modeled Constitutions of the Americas:
    - 8 admit Gödel's classic 2-step self-amendment loophole
      (US, Mexico, Chile, Argentina, Peru, Uruguay, Panama, Paraguay)
    - 8 block Gödel's classic loophole
      (Brazil, Colombia, El Salvador, Canada, Costa Rica, Ecuador, Dominican Republic, Bolivia)
    - 6 satisfy the full unbounded-horizon `SafeInvariant` against legal autocracy
      (Brazil, Colombia, Canada, Costa Rica, Ecuador, Dominican Republic)
    - 2 block Gödel's loophole yet remain vulnerable to the 3-step court-capture bypass
      (El Salvador, Bolivia)
    - 4 expose a 1-step unilateral executive emergency decree pathway
      (Argentina, Peru, Panama, Ecuador)
    - 1 exposes a 1-step legislative rights-override pathway (Canada s. 33)
-/
theorem full_americas_16_country_census :
    fullAmericasCatalog.length = 16 ∧
    (fullAmericasCatalog.filter (fun c =>
      c.entrenchmentIsSelfAmendable && !c.hasAmendmentJudicialReview)).length = 8 ∧
    (fullAmericasCatalog.filter (fun c =>
      c.hasEntrenchmentClause && !c.entrenchmentIsSelfAmendable &&
      c.hasAmendmentJudicialReview && c.judicialRemovalThreshold != .simpleMajority)).length = 6 ∧
    (fullAmericasCatalog.filter (fun c =>
      c.hasEntrenchmentClause && !c.entrenchmentIsSelfAmendable &&
      c.hasAmendmentJudicialReview && c.judicialRemovalThreshold == .simpleMajority)).length = 2 ∧
    (fullAmericasCatalog.filter (fun c =>
      c.hasExecutiveEmergencyDecree && !c.emergencyRequiresLegislativeApproval)).length = 4 ∧
    (fullAmericasCatalog.filter (fun c =>
      c.hasNotwithstandingOverride)).length = 1 := by
  decide

end GodelAmericas
