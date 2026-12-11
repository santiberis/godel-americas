/-
  GodelAmericas/Theorems35.lean
  v2.0 kernel-verified individual, regional, and complete 35-country Western Hemisphere
  census theorems across ALL 35 sovereign states of the Americas (100% OAS coverage).
  Zero Mathlib, zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Kernel
import GodelAmericas.Americas
import GodelAmericas.Theorems
import GodelAmericas.AmericasExtended
import GodelAmericas.TheoremsExtended
import GodelAmericas.Hemisphere35

namespace GodelAmericas

/--
  Theorem 27: Guatemala (Const. 1985 Art. 277–281 explicit cláusula pétrea) achieves
  unbounded-horizon formal safety against legal autocracy, blocks Gödel's Loophole,
  entrenches presidential term limits (Art. 187 / Art. 281), and withholds general
  presidential pardon power.
-/
theorem guatemala_art281_entrenchment :
    ¬ CanReachAutocracy guatemala ∧
    ¬ HasGodelLoophole guatemala ∧
    guatemala.hasTermLimitEntrenchment = true ∧
    guatemala.presidentialPardonScope = .none := by
  refine ⟨constitutional_safety_theorem guatemala rfl rfl rfl (by decide), ?_, rfl, rfl⟩
  rw [godel_loophole_iff]; decide

/--
  Theorem 28: Honduras (Const. 1982 Art. 373–374 + 2012/2015 Sala crisis) blocks 1-step
  capture and classic Gödel self-amendment via Art. 374, YET admits the 2-step court-capture
  bypass neutralizing entrenchment and reaches autocracy in 3 legal steps.
-/
theorem honduras_court_capture_pathway :
    ¬ HasGodelLoophole honduras ∧
    ¬ CanReachAutocracyIn 1 honduras ∧
    HasCourtCaptureBypass honduras ∧
    CanReachAutocracyIn 3 honduras := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide
  · refine ⟨{ cfg := { honduras with
                hasEntrenchmentClause := false
                hasTermLimitEntrenchment := false }
              isAutocracy := false
              courtCaptured := true
              emergencyRule := false
              rightsSuspended := false }, rfl, rfl, rfl⟩
  · let trace3 : List LegalMove :=
      [.captureCourt, .reinterpretEntrenchment, .directConstitutionalCapture]
    let target : ConstState :=
      { cfg := { honduras with
          hasEntrenchmentClause := false
          hasTermLimitEntrenchment := false }
        isAutocracy := true
        courtCaptured := true
        emergencyRule := false
        rightsSuspended := false }
    have hrun : runTrace (initialState honduras) trace3 = some target := rfl
    exact ⟨target, runTrace_sound (initialState honduras) target trace3 hrun, rfl⟩

/--
  Theorem 29 (Hemispheric Court-Capture Trilogy: Honduras 2015, Bolivia 2017, El Salvador 2021):
  All three jurisdictions block Gödel's classic self-amendment loophole through entrenchment,
  yet share the exact same 2-step court-capture bypass and 3-step autocracy pathway.
-/
theorem honduras_2015_court_capture_parallel :
    ¬ HasGodelLoophole honduras ∧
    ¬ HasGodelLoophole bolivia ∧
    ¬ HasGodelLoophole elSalvador ∧
    HasCourtCaptureBypass honduras ∧
    HasCourtCaptureBypass bolivia ∧
    HasCourtCaptureBypass elSalvador ∧
    CanReachAutocracyIn 3 honduras ∧
    CanReachAutocracyIn 3 bolivia ∧
    CanReachAutocracyIn 3 elSalvador :=
  ⟨honduras_court_capture_pathway.1,
   bolivia_court_capture_pathway.1,
   el_salvador_court_capture_pathway.1,
   honduras_court_capture_pathway.2.2.1,
   bolivia_court_capture_pathway.2.2.1,
   el_salvador_court_capture_pathway.2.2.1,
   honduras_court_capture_pathway.2.2.2,
   bolivia_court_capture_pathway.2.2.2,
   el_salvador_court_capture_pathway.2.2.2⟩

/--
  Theorem 30: Nicaragua (Const. 1987 Art. 191–195) admits both Gödel's 2-step self-amendment
  loophole and 1-step direct constitutional capture.
-/
theorem nicaragua_has_godel_loophole_and_one_step :
    HasGodelLoophole nicaragua ∧ CanReachAutocracyIn 1 nicaragua := by
  constructor
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide

/--
  Theorem 31: Venezuela (Const. 1999 Art. 340–349 Constituent Assembly pathway) admits
  both Gödel's 2-step self-amendment loophole and 1-step direct constitutional capture
  through the unconstrained Art. 347–349 Asamblea Nacional Constituyente mechanism.
-/
theorem venezuela_constituent_assembly_pathway :
    HasGodelLoophole venezuela ∧
    CanReachAutocracyIn 1 venezuela ∧
    CanReachAutocracy venezuela := by
  have hgodel : HasGodelLoophole venezuela := by
    rw [godel_loophole_iff]; decide
  have hone : CanReachAutocracyIn 1 venezuela := by
    rw [one_step_capture_iff]; decide
  exact ⟨hgodel, hone, godelLoophole_implies_canReachAutocracy hgodel⟩

/--
  Theorem 32: Cuba (Const. 2019 Art. 226–229 explicit socialism cláusula pétrea) textually
  blocks both 1-step capture and classic 2-step Gödel self-amendment via Art. 229, YET lacks
  independent substantive judicial review of amendments (Art. 108(c)) — placing Cuba in the
  unique hemispheric regime of textual entrenchment without judicial review.
-/
theorem cuba_art229_entrenchment :
    ¬ HasGodelLoophole cuba ∧
    ¬ CanReachAutocracyIn 1 cuba ∧
    cuba.hasEntrenchmentClause = true ∧
    cuba.entrenchmentIsSelfAmendable = false ∧
    cuba.hasAmendmentJudicialReview = false := by
  refine ⟨?_, ?_, rfl, rfl, rfl⟩
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide

/--
  Theorem 33: Haiti (Const. 1987/2011 Art. 282–284 explicit cláusula pétrea + Art. 190 bis
  Conseil Constitutionnel) satisfies `SafeInvariant` **strictly on the written constitutional text**
  and blocks Gödel's Loophole in the formal state machine.

  **DE FACTO CAVEAT:** Haiti's 2011/2012 *Conseil Constitutionnel* (Art. 190 bis) was never
  constituted in practice, and Haiti has lacked a functioning parliament and elected president.
  This theorem models strictly the *written constitutional text* — NOT real-world political
  stability or de facto institutional enforcement.
-/
theorem haiti_art284_textual_entrenchment_safe :
    ¬ CanReachAutocracy haiti ∧ ¬ HasGodelLoophole haiti := by
  refine ⟨constitutional_safety_theorem haiti rfl rfl rfl (by decide), ?_⟩
  rw [godel_loophole_iff]; decide

/--
  Theorem 34: Belize (Const. 1981 s. 69 + *Bowen v. AG* basic structure doctrine) achieves
  unbounded-horizon formal safety against legal autocracy, uniquely among the 11 Commonwealth
  Caribbean Westminster constitutions.
-/
theorem belize_bowen_basic_structure_safe :
    ¬ CanReachAutocracy belize ∧ ¬ HasGodelLoophole belize := by
  refine ⟨constitutional_safety_theorem belize rfl rfl rfl (by decide), ?_⟩
  rw [godel_loophole_iff]; decide

/--
  Theorem 35 (Caribbean Westminster Supermajority & Judicial-Tenure Guard):
  Across all 11 Commonwealth Caribbean Westminster constitutions:
    - Every single one requires a 2/3 or 3/4 parliamentary supermajority for entrenched amendment;
    - Every single one protects judges against simple-majority removal (blocking court capture);
    - Exactly 1 (Belize, via *Bowen v. AG*) satisfies full unbounded `SafeInvariant`;
    - Exactly 10 remain structurally open to Gödel's 2-step self-amendment loophole.
-/
theorem caribbean_westminster_supermajority_guard :
    caribbeanWestminsterCatalog.length = 11 ∧
    (caribbeanWestminsterCatalog.filter (fun c =>
      c.amendmentThreshold == .twoThirds || c.amendmentThreshold == .threeQuarters)).length = 11 ∧
    (caribbeanWestminsterCatalog.filter (fun c =>
      c.judicialRemovalThreshold != .simpleMajority)).length = 11 ∧
    (caribbeanWestminsterCatalog.filter (fun c =>
      c.hasEntrenchmentClause && !c.entrenchmentIsSelfAmendable &&
      c.hasAmendmentJudicialReview && c.judicialRemovalThreshold != .simpleMajority)).length = 1 ∧
    (caribbeanWestminsterCatalog.filter (fun c =>
      c.entrenchmentIsSelfAmendable && !c.hasAmendmentJudicialReview)).length = 10 := by
  decide

/--
  Theorem 36 (Guiana Shield Comparative Result):
  Both Guyana (Const. 1980 Art. 164) and Suriname (Const. 1987 Art. 114) admit Gödel's
  2-step self-amendment loophole and 1-step direct capture while protecting judicial tenure
  against simple-majority legislative removal.
-/
theorem guiana_shield_self_amendable :
    HasGodelLoophole guyana ∧
    HasGodelLoophole suriname ∧
    CanReachAutocracyIn 1 guyana ∧
    CanReachAutocracyIn 1 suriname ∧
    guyana.judicialRemovalThreshold ≠ .simpleMajority ∧
    suriname.judicialRemovalThreshold ≠ .simpleMajority := by
  refine ⟨?_, ?_, ?_, ?_, by decide, by decide⟩
  · rw [godel_loophole_iff]; decide
  · rw [godel_loophole_iff]; decide
  · rw [one_step_capture_iff]; decide
  · rw [one_step_capture_iff]; decide

/--
  Theorem 37 (Master Complete 35-Country Western Hemisphere Census):
  Across ALL 35 sovereign states of the Americas (100% of the OAS / Western Hemisphere,
  zero sampling bias):
    - 22 admit Gödel's classic 2-step self-amendment loophole
    - 9 satisfy the full unbounded-horizon `SafeInvariant` against legal autocracy
      (Brazil, Colombia, Canada, Costa Rica, Ecuador, Dominican Republic, Guatemala, Haiti, Belize)
    - 3 block Gödel's loophole via entrenchment yet fall to the 3-step court-capture bypass
      (El Salvador 2021, Bolivia 2017, Honduras 2015)
    - 1 exhibits textual entrenchment without independent judicial review (Cuba Art. 229)
    - Exact exhaustive partition: 22 + 9 + 3 + 1 = 35
    - 4 expose a 1-step unilateral executive emergency decree pathway
      (Argentina, Peru, Panama, Ecuador)
    - 1 exposes a 1-step legislative rights-override pathway (Canada s. 33)
-/
theorem full_hemisphere_35_census :
    fullHemisphere35Catalog.length = 35 ∧
    (fullHemisphere35Catalog.filter (fun c =>
      c.entrenchmentIsSelfAmendable && !c.hasAmendmentJudicialReview)).length = 22 ∧
    (fullHemisphere35Catalog.filter (fun c =>
      c.hasEntrenchmentClause && !c.entrenchmentIsSelfAmendable &&
      c.hasAmendmentJudicialReview && c.judicialRemovalThreshold != .simpleMajority)).length = 9 ∧
    (fullHemisphere35Catalog.filter (fun c =>
      c.hasEntrenchmentClause && !c.entrenchmentIsSelfAmendable &&
      c.hasAmendmentJudicialReview && c.judicialRemovalThreshold == .simpleMajority)).length = 3 ∧
    (fullHemisphere35Catalog.filter (fun c =>
      c.hasEntrenchmentClause && !c.entrenchmentIsSelfAmendable &&
      !c.hasAmendmentJudicialReview)).length = 1 ∧
    (fullHemisphere35Catalog.filter (fun c =>
      c.hasExecutiveEmergencyDecree && !c.emergencyRequiresLegislativeApproval)).length = 4 ∧
    (fullHemisphere35Catalog.filter (fun c =>
      c.hasNotwithstandingOverride)).length = 1 := by
  decide

end GodelAmericas
