/-
  GodelAmericas/Americas.lean
  Concrete formal models of 8 Constitutions of the Americas with real
  constitutional article citations, plus a formal counterfactual for Brazil's
  Art. 60 §4° double-revision ("dupla revisão") test.
-/

import GodelAmericas.Kernel

namespace GodelAmericas

/--
  United States Constitution (1787).
  - Art. V: 2/3 of both Houses + 3/4 of States (`twoThirdsPlusStates`).
    Classic 1947 Gödel Loophole: Art. V does not entrench the democratic form of
    government and is NOT self-entrenched (`entrenchmentIsSelfAmendable = true`).
  - Art. I §3 cl. 6: Judicial removal via 2/3 Senate impeachment (`twoThirds`).
  - Art. II §2 cl. 1: Broad federal presidential pardon power (`broad`).
  - Coleman v. Miller (1939): Political question doctrine — no substantive judicial
    review of constitutional amendments (`hasAmendmentJudicialReview = false`).
-/
def unitedStates : Constitution where
  country := "United States (U.S. Const., Art. V)"
  amendmentThreshold := .twoThirdsPlusStates
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := false
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .broad
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Mexico — Constitución Política de los Estados Unidos Mexicanos (CPEUM, 1917;
  incorporating the Oct. 31, 2024 "supremacía constitucional" reform).
  - Art. 135: 2/3 of Congress present + majority of state legislatures (`twoThirdsPlusStates`).
    No substantive cláusula pétrea; Art. 135 is self-amendable.
  - Art. 29: Executive suspension of guarantees requires Congressional approval + SCJN review.
  - Art. 105 & Art. 107 (Oct. 31, 2024 reform): Explicitly bars amparo, acciones de
    inconstitucionalidad, and controversias constitucionales against constitutional amendments
    (`hasAmendmentJudicialReview = false`).
  - Art. 110: Juicio político by 2/3 Senate (`twoThirds`).
  - Art. 89 frac. XIV: Limited federal indulto (`limited`).
-/
def mexico : Constitution where
  country := "Mexico (CPEUM, Art. 135, Art. 29, 2024 Art. 105/107)"
  amendmentThreshold := .twoThirdsPlusStates
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Brazil — Constituição da República Federativa do Brasil (CF/88).
  - Art. 60 §2°: 3/5 of both Houses in two rounds (`threeFifths`).
  - Art. 60 §4°: Explicit cláusulas pétreas (federation, direct/secret/universal/periodic vote,
    separation of powers, individual rights and guarantees).
  - STF jurisprudence (e.g., ADI 939, MS 20.257): Rejects "dupla revisão" (double revision),
    treating Art. 60 §4° itself as implicitly self-entrenched (`entrenchmentIsSelfAmendable = false`)
    and enforcing substantive judicial review of PECs/ECs (`hasAmendmentJudicialReview = true`).
  - Art. 62 & Art. 136–137: Medidas Provisórias and Estado de Defesa/Sítio require
    Congresso Nacional approval.
  - Art. 52 II: 2/3 Senado Federal for STF removal (`twoThirds`).
  - Art. 84 XII & Art. 5° XLIII: Limited presidential indulto (`limited`).
-/
def brazil : Constitution where
  country := "Brazil (CF/88, Art. 60 §4°)"
  amendmentThreshold := .threeFifths
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/--
  Formal counterfactual for Brazil's CF/88 Art. 60 §4° ("dupla revisão" / double revision test):
  Identical to `brazil` except Art. 60 §4° is NOT self-entrenched and lacks substantive
  judicial review. Used to formally prove that Art. 60 §4°'s self-protection is necessary
  to close Gödel's 2-step Loophole.
-/
def brazilDoubleRevision : Constitution :=
  { brazil with
    country := "Brazil CF/88 (Counterfactual: Art. 60 §4° self-amendable, no review)"
    entrenchmentIsSelfAmendable := true
    hasAmendmentJudicialReview := false }

/--
  Colombia — Constitución Política de Colombia (1991).
  - Art. 374–379: Acto Legislativo requires absolute majority in second legislative period
    (`absoluteMajority`).
  - Constitutional Court substitution doctrine (Sentencias C-551/2003, C-141/2010):
    Congress may amend but never "substitute" the defining democratic axes of the 1991 Charter
    (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`,
    `hasAmendmentJudicialReview = true`).
  - Art. 197 (Acto Legislativo 02/2015): Presidential term limit entrenched against ordinary
    legislative amendment (`hasTermLimitEntrenchment = true`).
  - Art. 212–215 & Art. 241 num. 7: Estados de Excepción require Congressional and automatic
    Constitutional Court control.
  - Art. 174–175: 2/3 Senado judicial removal (`twoThirds`).
-/
def colombia : Constitution where
  country := "Colombia (CP 1991, Art. 374–379 + Substitution Doctrine)"
  amendmentThreshold := .absoluteMajority
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := true
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/--
  Chile — Constitución Política de la República (CPR).
  - Art. 127–129 (as amended by Law 21.481 of 2022): 4/7 quorum in both Chambers (`fourSevenths`).
    No substantive cláusulas pétreas; Chapter XV itself is self-amendable.
  - Art. 39–45: Estados de Excepción Constitucional require Congressional approval.
  - Art. 53 num. 1: Senate absolute majority ("la mayoría de los senadores en ejercicio")
    removes Supreme Court judges for notable abandonment of duties (`absoluteMajority`).
  - Art. 93 num. 3: Tribunal Constitucional reviews only procedural, not substantive, defects
    in constitutional amendments (`hasAmendmentJudicialReview = false`).
-/
def chile : Constitution where
  country := "Chile (CPR, Art. 127–129)"
  amendmentThreshold := .fourSevenths
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .absoluteMajority
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Argentina — Constitución de la Nación Argentina (CN, 1853/1994).
  - Art. 30: 2/3 Congress declares necessity of reform + Convención Constituyente (`twoThirds`).
    Explicitly amendable "en el todo o en cualquiera de sus partes" (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`).
  - Art. 99 inc. 3 + Law 26.122: Decretos de Necesidad y Urgencia (DNU) take immediate legal
    effect without affirmative legislative approval and survive unless rejected by BOTH Chambers
    (`hasExecutiveEmergencyDecree = true`, `emergencyRequiresLegislativeApproval = false`).
  - Art. 53 & Art. 59: 2/3 Senado for CSJN removal (`twoThirds`).
  - CSJN Schiffrin (2017): Broad deference to Constituent Convention (`hasAmendmentJudicialReview = false`).
-/
def argentina : Constitution where
  country := "Argentina (CN, Art. 30 + Art. 99 inc. 3 DNU)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := false
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  El Salvador — Constitución de la República (1983, with 2021 Sala de lo Constitucional crisis).
  - Art. 248: Two-legislature amendment (2/3 ratification) + Art. 248 inc. 4 explicit cláusula
    pétrea protecting form of government, territory, and presidential alternation.
  - Art. 152 ord. 1° & Art. 154: Entrenched presidential term limit (`hasTermLimitEntrenchment = true`).
  - May 1, 2021 & Sept. 3, 2021 (Resolution 1-2021): Legislative Assembly removed the 5 magistrates
    of the Sala de lo Constitucional (`judicialRemovalThreshold = simpleMajority` in practice/statute),
    and the replacement Sala reinterpreted Art. 152 ord. 1° to allow immediate re-election despite
    Art. 248 inc. 4.
  - Art. 29: Régimen de Excepción requires Legislative Assembly approval.
-/
def elSalvador : Constitution where
  country := "El Salvador (Const. 1983, Art. 248 + Art. 152/154 + 2021 Sala)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := true
  judicialRemovalThreshold := .simpleMajority
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/--
  Canada — Constitution Act, 1982 (Part V s. 38–49 + s. 33 Notwithstanding Clause).
  - General amending formula (`s. 38`): 7/50 formula (Parliament + at least 7 provinces
    representing ≥ 50% of the population of all provinces).
  - Self-amendment of Part V (`s. 41(e)`): requires **unanimity** of Parliament and all
    10 provincial legislatures specifically to amend the amending formula itself
    (`amendmentThreshold = unanimous` here models the `s. 41(e)` self-amendment rule,
    distinct from the `s. 38` 7/50 general formula; `hasEntrenchmentClause = true`,
    `entrenchmentIsSelfAmendable = false`).
  - s. 41(d): Supreme Court composition entrenched under unanimity (`judicialRemovalThreshold = unanimous`).
  - Reference re Senate Reform (2014): Substantive Supreme Court review of Part V amendments
    (`hasAmendmentJudicialReview = true`).
  - s. 33 Notwithstanding Clause: Allows Parliament or a provincial legislature by simple majority
    to override Charter ss. 2 and 7–15 for renewable 5-year periods (`hasNotwithstandingOverride = true`).
-/
def canada : Constitution where
  country := "Canada (Constitution Act 1982, s. 38–49 + s. 33)"
  amendmentThreshold := .unanimous
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .unanimous
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := true

/-- The 8 modeled Constitutions of the Americas. -/
def americasCatalog : List Constitution :=
  [unitedStates, mexico, brazil, colombia, chile, argentina, elSalvador, canada]

end GodelAmericas
