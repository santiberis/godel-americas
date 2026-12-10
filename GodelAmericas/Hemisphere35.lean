/-
  GodelAmericas/Hemisphere35.lean
  v2.0 complete Western Hemisphere expansion: the remaining 19 sovereign states
  of the Americas (expanding the catalog from 16 -> ALL 35 OAS / sovereign states
  of the Western Hemisphere — 100% coverage, zero sampling bias):
    17. Guatemala (Const. 1985, Art. 277–281 explicit cláusula pétrea)
    18. Honduras (Const. 1982, Art. 373–374 + 2015 Sala reinterpretation)
    19. Nicaragua (Const. 1987, Art. 191–195)
    20. Venezuela (Const. 1999, Art. 340–349 Constituent Assembly pathway)
    21. Cuba (Const. 2019, Art. 226–229 explicit socialism cláusula pétrea)
    22. Haiti (Const. 1987/2011, Art. 282–284 explicit cláusula pétrea)
    23. Jamaica (Const. 1962, s. 49)
    24. Trinidad & Tobago (Const. 1976, s. 54)
    25. Barbados (Const. 1966, s. 49)
    26. Bahamas (Const. 1973, Art. 54)
    27. Belize (Const. 1981, s. 69 + Bowen v. AG basic structure)
    28. Guyana (Const. 1980, Art. 164)
    29. Suriname (Const. 1987, Art. 114)
    30. Antigua & Barbuda (Const. 1981, s. 47)
    31. Dominica (Const. 1978, s. 42)
    32. Grenada (Const. 1973, s. 39)
    33. Saint Kitts & Nevis (Const. 1983, s. 38)
    34. Saint Lucia (Const. 1978, s. 41)
    35. Saint Vincent & the Grenadines (Const. 1979, s. 38)

  Zero external dependencies (pure Lean 4 core). Zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Kernel
import GodelAmericas.Americas
import GodelAmericas.AmericasExtended

namespace GodelAmericas

/--
  Guatemala — Constitución Política de la República de Guatemala (1985).
  - Art. 277–280: Reform requires 2/3 of Congress + popular consultation (referendum)
    (`twoThirds`), or Asamblea Nacional Constituyente (Art. 278) for core rights.
  - Art. 281 (explicit *cláusula pétrea* — "Artículos no reformables"): Expressly declares
    unamendable the republican democratic form of government, presidential no-reelection
    (Art. 187), prohibition of extending presidential tenure, and Art. 281 itself
    (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`,
    `hasTermLimitEntrenchment = true`).
  - Art. 268 & Art. 272: Corte de Constitucionalidad enforces constitutional supremacy and
    Art. 281 limits (`hasAmendmentJudicialReview = true`).
  - Art. 138–139: States of exception must be submitted to Congress within 3 days for
    ratification, modification, or disapproval (`emergencyRequiresLegislativeApproval = true`).
  - Art. 165 lit. h & Art. 270: Removal of high magistrates requires 2/3 of Congress (`twoThirds`).
  - Art. 171 lit. g: Political amnesty belongs to Congress; no general presidential pardon (`none`).
-/
def guatemala : Constitution where
  country := "Guatemala (Const. 1985, Art. 277–281 Cláusula Pétrea)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := true
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .none
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/--
  Honduras — Constitución de la República de Honduras (1982, with 2012/2015 Sala crisis).
  - Art. 373: Amendment requires 2/3 of the National Congress in two consecutive ordinary
    legislative sessions (`twoThirds`).
  - Art. 374 (explicit *cláusula pétrea*): Prohibits reforming Art. 374 itself, form of
    government, territory, presidential term, and the Art. 239 ban on presidential re-election
    (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`,
    `hasTermLimitEntrenchment = true`).
  - Art. 313 & Art. 316: Sala de lo Constitucional exercises constitutional review
    (`hasAmendmentJudicialReview = true`).
  - Dec. 2012 & April 22, 2015 (RI-1343-2014 / RI-0243-2015): National Congress dismissed
    4 of 5 Sala magistrates by simple legislative majority (`judicialRemovalThreshold = simpleMajority`),
    and the replacement Sala declared Art. 239 and Art. 374 inapplicable — structurally parallel
    to El Salvador (2021) and Bolivia (2017).
  - Art. 187–188: Suspension of guarantees requires Congressional ratification
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 245 num. 24: Limited presidential indulto (`limited`).
-/
def honduras : Constitution where
  country := "Honduras (Const. 1982, Art. 373–374 + 2015 Sala)"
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
  Nicaragua — Constitución Política de la República de Nicaragua (1987).
  - Art. 191–195: Partial reform requires 60% of the National Assembly in two legislative
    sessions (`threeFifths`); total reform requires 2/3 to convene a Constituent Assembly.
    No explicit *cláusula pétrea*; Art. 191–195 are self-amendable (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`).
  - Art. 187 & CSJ Sentencia 504/2009: No substantive judicial review blocking constitutional
    amendments (`hasAmendmentJudicialReview = false`).
  - Art. 150 num. 9 & Art. 185: Estado de Emergencia submitted to National Assembly within
    72 hours for ratification (`emergencyRequiresLegislativeApproval = true`).
  - Art. 138 num. 7: Qualified 60% legislative threshold for Supreme Court magistrate removal
    (`threeFifths`).
  - Art. 138 num. 3: Amnesty and indulto vested in the National Assembly (`none`).
-/
def nicaragua : Constitution where
  country := "Nicaragua (Const. 1987, Art. 191–195)"
  amendmentThreshold := .threeFifths
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .threeFifths
  presidentialPardonScope := .none
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Venezuela — Constitución de la República Bolivariana de Venezuela (1999).
  - Art. 340–349: While Enmienda (Art. 340) and Reforma (Art. 342) preserve fundamental
    principles, Art. 347–349 authorize convening an Asamblea Nacional Constituyente (2/3
    National Assembly, President, or 15% of voters; `twoThirds`) vested with unbounded
    original constituent power that constituted powers may not impede (Art. 349).
    Consequently, the Art. 347–349 pathway admits total self-amendment without judicial veto
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - Art. 337–339: Estados de Excepción submitted within 8 days to the National Assembly and
    TSJ (`emergencyRequiresLegislativeApproval = true`).
  - Art. 265: Removal of TSJ magistrates requires 2/3 of the National Assembly (`twoThirds`).
  - Art. 236 num. 19: Limited presidential indulto (`limited`).
-/
def venezuela : Constitution where
  country := "Venezuela (Const. 1999, Art. 340–349 Constituent Assembly)"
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
  Cuba — Constitución de la República de Cuba (2019).
  - Art. 226–228: Reform requires 2/3 of the Asamblea Nacional del Poder Popular (`twoThirds`),
    plus referendum for total reform or structural/rights changes.
  - Art. 229 (explicit socialism *cláusula pétrea*): Expressly declares unamendable the
    irrevocability of the socialist system (Art. 4) and the prohibition on negotiating under
    foreign coercion (Art. 16(a)) (`hasEntrenchmentClause = true`,
    `entrenchmentIsSelfAmendable = false`).
  - Art. 108(c): The National Assembly itself decides constitutionality; there is NO independent
    constitutional court with substantive review of amendments (`hasAmendmentJudicialReview = false`).
  - Art. 108(o): National Assembly elects and revokes Tribunal Supremo Popular judges by simple
    majority (`simpleMajority`).
  - Art. 222–225: Exceptional situations subject to National Assembly / Council of State
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 128(ñ): Limited presidential indulto (`limited`).
-/
def cuba : Constitution where
  country := "Cuba (Const. 2019, Art. 226–229 Cláusula Pétrea)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .simpleMajority
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Haiti — Constitution de la République d'Haïti (1987, amended 2011).
  - Art. 282–284: Two-legislature amendment requiring 2/3 of each Chamber (`twoThirds`);
    Art. 284.3 prohibits constitutional amendment by referendum.
  - Art. 284.4 (explicit *cláusula pétrea*): "Nulle révision de la Constitution ne peut porter
    atteinte au caractère démocratique et républicain de l'État" (`hasEntrenchmentClause = true`,
    `entrenchmentIsSelfAmendable = false`).
  - Art. 190 bis (2011 amendment): Textually establishes the Conseil Constitutionnel with
    constitutional review authority (`hasAmendmentJudicialReview = true`), though chronically
    unconstituted in practice.
  - Art. 186: Removal via Senate sitting as High Court of Justice by 2/3 vote (`twoThirds`).
  - Art. 278: State of siege requires legislative ratification (`emergencyRequiresLegislativeApproval = true`).
  - Art. 146: Limited presidential pardon (`limited`).
-/
def haiti : Constitution where
  country := "Haiti (Const. 1987/2011, Art. 282–284 Cláusula Pétrea)"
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
  Jamaica — Constitution of Jamaica (1962), s. 49.
  - s. 49(2)–(4): Entrenched provisions require 2/3 of both Houses (`twoThirds`); deeply
    entrenched provisions (including s. 49 itself) require 2/3 + referendum. No unamendable
    cláusula pétrea; s. 49 is self-amendable (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`, `hasAmendmentJudicialReview = false`).
  - s. 100 / s. 106: Judicial removal solely via independent tribunal + Privy Council
    (protected non-simple-majority threshold, modeled as `twoThirds`).
  - s. 20 / s. 26: State of public emergency expires after 14 days without parliamentary
    approval (`emergencyRequiresLegislativeApproval = true`).
  - s. 90: Limited prerogative of mercy on Privy Council of Jamaica advice (`limited`).
-/
def jamaica : Constitution where
  country := "Jamaica (Const. 1962, s. 49)"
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
  Trinidad & Tobago — Constitution of Trinidad and Tobago (1976), s. 54.
  - s. 54(2)–(3): Deeply entrenched provisions (including s. 54 itself) require 3/4 of the
    House of Representatives and 2/3 of the Senate (`threeQuarters`). Self-amendable with no
    unamendable cláusula pétrea (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`, `hasAmendmentJudicialReview = false`).
  - s. 137: Judicial removal solely via independent tribunal + Privy Council (`threeQuarters`).
  - s. 8–10: State of emergency requires House of Representatives approval after 15 days
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 87: Limited presidential pardon on Advisory Committee advice (`limited`).
-/
def trinidadTobago : Constitution where
  country := "Trinidad & Tobago (Const. 1976, s. 54)"
  amendmentThreshold := .threeQuarters
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .threeQuarters
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Barbados — Constitution of Barbados (1966, Republic Amendment 2021), s. 49.
  - s. 49(2): Entrenched provisions (including s. 49 itself, rights, and judiciary) require
    2/3 of all members of both Houses (`twoThirds`). Self-amendable with no unamendable
    cláusula pétrea (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - s. 84: Judicial removal solely via independent tribunal + Caribbean Court of Justice
    (`twoThirds`).
  - s. 25: Emergency proclamation requires parliamentary approval within 30 days
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 78: Limited presidential pardon on Privy Council of Barbados advice (`limited`).
-/
def barbados : Constitution where
  country := "Barbados (Const. 1966, s. 49)"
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
  Bahamas — Constitution of The Bahamas (1973), Art. 54.
  - Art. 54(2)–(3): Deeply entrenched provisions (including Art. 54 itself) require 3/4 of
    both Houses + referendum (`threeQuarters`). Self-amendable with no unamendable cláusula
    pétrea (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - Art. 96 / Art. 102: Judicial removal solely via independent tribunal + Privy Council
    (`threeQuarters`).
  - Art. 29: Emergency proclamation requires parliamentary approval within 14 days
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 90: Limited prerogative of mercy (`limited`).
-/
def bahamas : Constitution where
  country := "Bahamas (Const. 1973, Art. 54)"
  amendmentThreshold := .threeQuarters
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .threeQuarters
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Belize — Constitution of Belize (1981), s. 69 + *Bowen v. Attorney General* (2009).
  - s. 69(3)–(4): Entrenched Schedule 2 provisions require 3/4 of the House of Representatives
    (`threeQuarters`) plus a 90-day waiting period.
  - *Bowen v. AG* (2009) & *British Caribbean Bank v. AG* (2012): Belize's Supreme Court and
    Court of Appeal adopted the judicial **basic structure doctrine**, holding that even a
    3/4 amendment under s. 69 cannot destroy the democratic structure, separation of powers,
    or rule of law (`hasEntrenchmentClause = true`, `entrenchmentIsSelfAmendable = false`,
    `hasAmendmentJudicialReview = true`).
  - s. 98 / s. 102: Judicial removal solely via independent tribunal + CCJ (`threeQuarters`).
  - s. 18: Emergency proclamation requires National Assembly approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 52: Limited prerogative of mercy (`limited`).
-/
def belize : Constitution where
  country := "Belize (Const. 1981, s. 69 + Bowen Basic Structure)"
  amendmentThreshold := .threeQuarters
  hasEntrenchmentClause := true
  entrenchmentIsSelfAmendable := false
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .threeQuarters
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := true
  hasNotwithstandingOverride := false

/--
  Guyana — Constitution of the Co-operative Republic of Guyana (1980), Art. 164.
  - Art. 164(2): Entrenched provisions require 2/3 of the National Assembly (`twoThirds`) or
    parliamentary majority + referendum. Self-amendable with no unamendable cláusula pétrea
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - Art. 197: Judicial removal solely via independent tribunal (`twoThirds`).
  - Art. 150: State of emergency expires after 14 days without National Assembly approval
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 188: Broad presidential pardon authority (`broad`).
-/
def guyana : Constitution where
  country := "Guyana (Const. 1980, Art. 164)"
  amendmentThreshold := .twoThirds
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .twoThirds
  presidentialPardonScope := .broad
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Suriname — Grondwet van de Republiek Suriname (1987), Art. 114.
  - Art. 114: Constitutional amendment requires 2/3 of the National Assembly (`twoThirds`).
    No textual cláusula pétrea; Art. 114 is self-amendable (`hasEntrenchmentClause = false`,
    `entrenchmentIsSelfAmendable = true`).
  - Art. 144: Constitutional Court reviews statutes and treaties, not substantive constitutional
    amendments (`hasAmendmentJudicialReview = false`).
  - Art. 141–142: Judges appointed for life; removal only by High Court of Justice (`twoThirds`).
  - Art. 72(c) & Art. 102: State of emergency requires National Assembly approval
    (`emergencyRequiresLegislativeApproval = true`).
  - Art. 109: Limited presidential pardon after judicial advice (`limited`).
-/
def suriname : Constitution where
  country := "Suriname (Const. 1987, Art. 114)"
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
  Antigua & Barbuda — Constitution of Antigua and Barbuda (1981), s. 47.
  - s. 47(2)–(5): Deeply entrenched provisions (including s. 47 itself) require 2/3 of the
    House of Representatives + 90-day delay + 2/3 referendum (`twoThirds`). Self-amendable
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - ECSC judicial removal solely via independent tribunal + Privy Council (`twoThirds`).
  - s. 20: Emergency proclamation requires parliamentary approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 84: Limited prerogative of mercy (`limited`).
-/
def antiguaBarbuda : Constitution where
  country := "Antigua & Barbuda (Const. 1981, s. 47)"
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
  Dominica — Constitution of the Commonwealth of Dominica (1978), s. 42.
  - s. 42(2)–(3): Deeply entrenched provisions (including s. 42 itself) require 3/4 of
    elected members of the House of Assembly + referendum (`threeQuarters`). Self-amendable
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - ECSC judicial removal solely via independent tribunal + CCJ (`threeQuarters`).
  - s. 17: Emergency proclamation requires House of Assembly approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 73: Limited presidential pardon (`limited`).
-/
def dominica : Constitution where
  country := "Dominica (Const. 1978, s. 42)"
  amendmentThreshold := .threeQuarters
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .threeQuarters
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Grenada — Constitution of Grenada (1973), s. 39.
  - s. 39(2)–(5): Deeply entrenched provisions (including s. 39 itself) require 2/3 of the
    House of Representatives + 90-day delay + 2/3 referendum (`twoThirds`). Self-amendable
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - ECSC judicial removal solely via independent tribunal + Privy Council (`twoThirds`).
  - s. 17: Emergency proclamation requires parliamentary approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 72: Limited prerogative of mercy (`limited`).
-/
def grenada : Constitution where
  country := "Grenada (Const. 1973, s. 39)"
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
  Saint Kitts & Nevis — Constitution of Saint Christopher and Nevis (1983), s. 38.
  - s. 38(2)–(3): Deeply entrenched provisions (including s. 38 itself and Nevis autonomy)
    require 2/3 of Representatives + 90-day delay + 2/3 referendum (`twoThirds`). Self-amendable
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - ECSC judicial removal solely via independent tribunal + Privy Council (`twoThirds`).
  - s. 19: Emergency proclamation requires National Assembly approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 66: Limited prerogative of mercy (`limited`).
-/
def saintKittsNevis : Constitution where
  country := "Saint Kitts & Nevis (Const. 1983, s. 38)"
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
  Saint Lucia — Constitution of Saint Lucia (1978), s. 41.
  - s. 41(2)–(6): Deeply entrenched provisions (including s. 41 itself) require 3/4 of the
    House of Assembly + 90-day delay + referendum (`threeQuarters`). Self-amendable
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - ECSC judicial removal solely via independent tribunal + CCJ (`threeQuarters`).
  - s. 17: Emergency proclamation requires parliamentary approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 74: Limited prerogative of mercy (`limited`).
-/
def saintLucia : Constitution where
  country := "Saint Lucia (Const. 1978, s. 41)"
  amendmentThreshold := .threeQuarters
  hasEntrenchmentClause := false
  entrenchmentIsSelfAmendable := true
  hasExecutiveEmergencyDecree := true
  emergencyRequiresLegislativeApproval := true
  hasTermLimitEntrenchment := false
  judicialRemovalThreshold := .threeQuarters
  presidentialPardonScope := .limited
  hasAmendmentJudicialReview := false
  hasNotwithstandingOverride := false

/--
  Saint Vincent & the Grenadines — Constitution of Saint Vincent and the Grenadines (1979), s. 38.
  - s. 38(2)–(3): Deeply entrenched provisions (including s. 38 itself) require 2/3 of the
    House of Assembly + 90-day delay + 2/3 referendum (`twoThirds`). Self-amendable
    (`hasEntrenchmentClause = false`, `entrenchmentIsSelfAmendable = true`,
    `hasAmendmentJudicialReview = false`).
  - ECSC judicial removal solely via independent tribunal + Privy Council (`twoThirds`).
  - s. 17: Emergency proclamation requires House of Assembly approval
    (`emergencyRequiresLegislativeApproval = true`).
  - s. 65: Limited prerogative of mercy (`limited`).
-/
def saintVincentGrenadines : Constitution where
  country := "Saint Vincent & the Grenadines (Const. 1979, s. 38)"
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

/-- The 19 newly modeled sovereign states of the Americas in v2.0. -/
def hemisphere19Catalog : List Constitution :=
  [guatemala, honduras, nicaragua, venezuela, cuba, haiti,
   jamaica, trinidadTobago, barbados, bahamas, belize, guyana, suriname,
   antiguaBarbuda, dominica, grenada, saintKittsNevis, saintLucia, saintVincentGrenadines]

/-- The 11 Commonwealth Caribbean Westminster constitutional models. -/
def caribbeanWestminsterCatalog : List Constitution :=
  [jamaica, trinidadTobago, barbados, bahamas, belize,
   antiguaBarbuda, dominica, grenada, saintKittsNevis, saintLucia, saintVincentGrenadines]

/--
  The complete 35-country Western Hemisphere catalog:
  ALL 35 sovereign states of the Americas (100% OAS coverage, zero sampling bias).
-/
def fullHemisphere35Catalog : List Constitution :=
  fullAmericasCatalog ++ hemisphere19Catalog

end GodelAmericas
