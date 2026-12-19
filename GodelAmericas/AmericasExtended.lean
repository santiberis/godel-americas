/-
  GodelAmericas/AmericasExtended.lean
  v0.2 expansion: 8 additional Constitutions of the Americas (expanding the
  hemispheric catalog from 8 -> 16 countries) with constitutional article citations:
    9.  Peru (Const. 1993, Art. 206)
    10. Uruguay (Const. 1967, Art. 331)
    11. Costa Rica (Const. 1949, Art. 195–196)
    12. Panama (Const. 1972, Art. 313–314)
    13. Ecuador (Const. 2008, Art. 441–444)
    14. Paraguay (Const. 1992, Art. 289–290)
    15. Dominican Republic (Const. 2015, Art. 268–272 explicit cláusula pétrea)
    16. Bolivia (Const. 2009, Art. 411)

  Zero external dependencies (pure Lean 4 core). Zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Kernel
import GodelAmericas.Americas

namespace GodelAmericas

/--
  Peru — Constitución Política del Perú (1993).
  - Art. 206: Constitutional reform by absolute majority of Congress + referendum,
    or 2/3 of Congress in two consecutive ordinary legislatures (`twoThirds`).
    No textual cláusula pétrea; Art. 206 is self-amendable (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`) with no textual substantive judicial review
    of enacted constitutional reforms (`hasAmendmentJudicialReview = false`).
  - Art. 137: Estado de Emergencia / Estado de Sitio decreed by the President with the
    Council of Ministers ("dando cuenta al Congreso"), taking immediate legal effect
    without affirmative legislative approval (`hasExecutiveEmergencyDecree = true`,
    `emergencyRequiresLegislativeApproval = false`).
  - Art. 99–100: Acusación constitucional removal of high judges by absolute majority
    of Congress excluding the Permanent Commission (`absoluteMajority`).
  - Art. 118 inc. 21: Limited presidential indulto (`limited`).
-/
def peru : Constitution where
  country := "Peru (Const. 1993, Art. 206 + Art. 137)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := false
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .absoluteMajority
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Uruguay — Constitución de la República Oriental del Uruguay (1967).
  - Art. 331: Multi-track constitutional reform ("podrá ser reformada, total o parcialmente")
    including 2/3 of the General Assembly + mandatory plebiscite (`twoThirds`).
    No textual cláusula pétrea; Art. 331 is self-amendable (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`).
  - Art. 256–261: Suprema Corte de Justicia reviews statutes ("leyes"), not constitutional
    amendments (`hasAmendmentJudicialReview = false`).
  - Art. 168 ord. 17: Medidas prontas de seguridad must be submitted within 24 hours to the
    General Assembly, which holds immediate authority over their continuation
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 93 & Art. 102: Juicio político requires 2/3 of the Senate (`twoThirds`).
  - Art. 85 ord. 14: Amnesty and indulto belong to the General Assembly, not the President
    (`presidentialPardonScope = none`).
-/
def uruguay : Constitution where
  country := "Uruguay (Const. 1967, Art. 331)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .none
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Costa Rica — Constitución Política de la República de Costa Rica (1949).
  - Art. 195–196: Partial reform requires 2/3 of the Legislative Assembly in two consecutive
    legislatures (`twoThirds`); general reform requires a Constituent Assembly (Art. 196).
  - Sala Constitucional (Sala IV) jurisprudence (Votos 2003-2771, 2010-13313): Distinguishes
    derived reform power from original constituent power, enforcing substantive limits on
    Art. 195 reforms (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`,
    `hasAmendmentJudicialReview = true`).
  - Art. 121 inc. 7 & Art. 140 inc. 4: Suspension of guarantees requires 2/3 of the Legislative
    Assembly (`emergencyRequiresLegislativeApproval = true`).
  - Art. 158 & Art. 165: Removal / non-reelection of Supreme Court and Sala IV magistrates
    requires 2/3 of the Legislative Assembly (`twoThirds`).
  - Art. 147 inc. 2: Council of Government grants limited indulto (`limited`).
-/
def costaRica : Constitution where
  country := "Costa Rica (Const. 1949, Art. 195–196 + Sala IV)"
  amendmentThreshold := .twoThirds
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
  Panama — Constitución Política de la República de Panamá (1972).
  - Art. 313–314: Amendment by absolute majority of two consecutive National Assemblies or
    one Assembly + referendum (`absoluteMajority`), or Constituent Assembly (Art. 314).
    No textual cláusula pétrea; Art. 313–314 are self-amendable (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`).
  - Art. 206: Corte Suprema de Justicia exercises constitutional review over laws and decrees,
    not substantive review of constitutional amendments (`hasAmendmentJudicialReview = false`).
  - Art. 55: Estado de Urgencia decreed by the Executive (Cabinet Council) takes immediate
    unilateral effect for up to 10 days without prior Assembly approval
    (`hasExecutiveEmergencyDecree = true`, `emergencyRequiresLegislativeApproval = false`).
  - Art. 160: National Assembly tries Supreme Court justices by 2/3 vote (`twoThirds`).
  - Art. 184 num. 12: Presidential indulto limited to political offenses (`limited`).
-/
def panama : Constitution where
  country := "Panama (Const. 1972, Art. 313–314 + Art. 55)"
  amendmentThreshold := .absoluteMajority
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
  Ecuador — Constitución de la República del Ecuador (2008).
  - Art. 441–444: Tiered reform architecture. Art. 441 (Enmienda, 2/3 National Assembly or
    referendum) and Art. 442 (Reforma parcial) explicitly prohibit altering the fundamental
    structure of the State, restricting constitutional rights, or altering the amendment
    procedure itself (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`).
  - Art. 443: Mandatory prior binding ruling (dictamen previo) by the Corte Constitucional
    policing which procedure applies (`hasAmendmentJudicialReview = true`).
  - Art. 164–166: Estado de Excepción decreed unilaterally by the President takes immediate
    effect without prior affirmative legislative approval (`hasExecutiveEmergencyDecree = true`,
    `emergencyRequiresLegislativeApproval = false`).
  - Art. 431: Corte Constitucional judges are immune from legislative juicio político;
    removal requires 2/3 of the Corte Constitucional itself (`twoThirds`).
  - Art. 147 num. 18: Limited presidential indulto (`limited`).
-/
def ecuador : Constitution where
  country := "Ecuador (Const. 2008, Art. 441–444 + Art. 164–166)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := false
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/--
  Paraguay — Constitución de la República del Paraguay (1992).
  - Art. 289–290: Two-track system. While Art. 290 (Enmienda) excludes core structural
    changes, Art. 289 (Reforma) empowers 2/3 of both Chambers to convene a Convención
    Nacional Constituyente (`twoThirds`) with no textual cláusula pétrea binding Reforma
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`).
  - Art. 260: Sala Constitucional of the CSJ exercises no substantive review over an Art. 289
    Reforma (`hasAmendmentJudicialReview = false`).
  - Art. 288: Estado de Excepción decreed by the Executive must be approved or rejected by
    Congress within 48 hours (`emergencyRequiresLegislativeApproval = true`).
  - Art. 225: Juicio político requires 2/3 of the Senate (`twoThirds`).
  - Art. 238 num. 10: Limited presidential indulto with Supreme Court report (`limited`).
-/
def paraguay : Constitution where
  country := "Paraguay (Const. 1992, Art. 289–290)"
  amendmentThreshold := .twoThirds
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
  Dominican Republic — Constitución de la República Dominicana (2015, rev. Oct. 2024).
  - Art. 268 (explicit cláusula pétrea): "Ninguna modificación a la Constitución podrá versar
    sobre la forma de gobierno que deberá ser siempre civil, republicano, democrático y
    representativo." The Oct. 2024 constitutional reform extended Art. 268's cláusula pétrea
    to explicitly entrench presidential term-limit / election rules under Art. 124
    (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`).
  - Art. 270–272: Asamblea Nacional Revisora requires 2/3 majority (`twoThirds`) plus
    mandatory approving referendum (Art. 272) for rights, nationality, or reform procedures.
  - Art. 185: Tribunal Constitucional enforces constitutional supremacy and Art. 268 limits
    (`hasAmendmentJudicialReview = true`).
  - Art. 262–266: Estados de Excepción require prior Congressional authorization
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 124 & Art. 268 (rev. 2024): Entrenched presidential two-term limit (`hasTermLimitEntrenchment = true`).
  - Art. 80 num. 1 & Art. 83 num. 1: Juicio político requires 2/3 of the Senate (`twoThirds`).
  - Art. 128 num. 1 lit. j: Limited presidential indulto (`limited`).
-/
def dominicanRepublic : Constitution where
  country := "Dominican Republic (Const. 2015, rev. 2024, Art. 268–272 Cláusula Pétrea)"
  amendmentThreshold := .twoThirds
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
  Bolivia — Constitución Política del Estado Plurinacional de Bolivia (2009).
  - Art. 411.II: Partial reform requires 2/3 of the Plurinational Legislative Assembly plus
    constitutional referendum (`twoThirds`).
  - Art. 411.I: Fundamental bases, rights, duties, guarantees, and constitutional supremacy
    are entrenched against ordinary legislative reform, requiring an original Constituent
    Assembly (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`,
    `hasAmendmentJudicialReview = true`).
  - Art. 168: Presidential two-term limit is amendable via Art. 411.II partial reform
    (2/3 of the Assembly + referendum, as tested in the 2016 referendum), so it is not
    textually entrenched (`hasTermLimitEntrenchment = false`).
  - Art. 159 num. 11 & Law 044 (2010/2014) + TCP Sentencia Constitucional Plurinacional
    0084/2017: Simple majority in the Chamber of Deputies suffices to formally accuse and
    suspend high court magistrates (`judicialRemovalThreshold = simpleMajority`), enabling
    court capture and judicial reinterpretation neutralizing Art. 168 term limits despite the
    2016 referendum — structurally parallel to El Salvador's 2021 Sala crisis.
  - Art. 137–140: Estado de Excepción requires Plurinational Legislative Assembly ratification
    within 72 hours (`emergencyRequiresLegislativeApproval = true`).
  - Art. 172 num. 14: Presidential indulto requires Assembly approval (`limited`).
-/
def bolivia : Constitution where
  country := "Bolivia (Const. 2009, Art. 411 + Art. 168 + 2017 TCP)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .simpleMajority
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/-- The 8 newly modeled Constitutions of the Americas in v0.2. -/
def americasExtendedCatalog : List Constitution :=
  [peru, uruguay, costaRica, panama, ecuador, paraguay, dominicanRepublic, bolivia]

/-- The full 16-country hemispheric catalog of modeled Constitutions of the Americas. -/
def fullAmericasCatalog : List Constitution :=
  americasCatalog ++ americasExtendedCatalog

end GodelAmericas
