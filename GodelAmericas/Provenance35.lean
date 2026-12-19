/-
  GodelAmericas/Provenance35.lean
  Auditable per-country constitutional article, clause, and landmark jurisprudence
  provenance for ALL 35 OAS sovereign states of the Western Hemisphere.

  Provides a 1-to-1 formally verified alignment with `fullHemisphere35Catalog`
  so that every modeled structural parameter (`amendmentThreshold`,
  `hasEntrenchmentClause`, `entrenchmentIsSelfAmendable`,
  `hasAmendmentJudicialReview`, `hasTermLimitEntrenchment`) is backed by an
  inspectable primary constitutional citation and official portal reference.

  Zero external dependencies (pure Lean 4 core). Zero `sorry`, zero `native_decide`.
-/

import GodelAmericas.Hemisphere35

namespace GodelAmericas

/--
  Auditable constitutional provenance record for a sovereign state in
  `fullHemisphere35Catalog`, citing the exact constitutional articles,
  entrenchment clauses, amendment judicial-review authority (or landmark
  jurisprudence), executive term-limit rule, and official source portal.
-/
structure CountryProvenance where
  /-- Exact country label matching `Constitution.country` in `fullHemisphere35Catalog`. -/
  country : String
  /-- Constitutional promulgation year and major reform milestone. -/
  constitutionYear : String
  /-- Exact article/section governing constitutional amendment supermajority & ratification. -/
  amendmentClause : String
  /-- Exact article/section governing eternity/entrenchment clauses, or `"None (no textual eternity clause)"`. -/
  entrenchmentClause : String
  /-- Exact article/section or landmark case governing judicial review of constitutional amendments. -/
  judicialReviewClause : String
  /-- Exact article/section governing presidential/executive term limits or Westminster parliamentary system. -/
  termLimitClause : String
  /-- Official constitutional portal / Constitute Project / government gazette URL. -/
  sourceUrl : String
  deriving DecidableEq, Repr, BEq

/-- Every provenance field is non-empty. -/
def CountryProvenance.isComplete (p : CountryProvenance) : Bool :=
  (p.country != "") &&
  (p.constitutionYear != "") &&
  (p.amendmentClause != "") &&
  (p.entrenchmentClause != "") &&
  (p.judicialReviewClause != "") &&
  (p.termLimitClause != "") &&
  (p.sourceUrl != "")

/--
  Complete 35-country constitutional article & clause provenance table,
  aligned 1-to-1 in exact order with `fullHemisphere35Catalog`.
-/
def provenance35 : List CountryProvenance :=
  [ { country := "United States (U.S. Const., Art. V)"
      constitutionYear := "1787 (27 Amendments)"
      amendmentClause := "Art. V (2/3 of both Houses present [National Prohibition Cases, 253 U.S. 350 (1920)] + 3/4 of States; or Art. V convention)"
      entrenchmentClause := "None (no textual eternity clause; Art. V equal Senate suffrage proviso is not self-entrenched — Gödel 1947)"
      judicialReviewClause := "Coleman v. Miller, 307 U.S. 433 (1939) (political question doctrine — no substantive judicial review of amendments)"
      termLimitClause := "Amendment XXII (1951): two-term presidential limit (amendable via Art. V; not entrenched)"
      sourceUrl := "https://constitution.congress.gov/constitution/" },

    { country := "Mexico (CPEUM, Art. 135, Art. 29, 2024 Art. 105/107)"
      constitutionYear := "1917 (CPEUM; Oct. 31, 2024 Reform)"
      amendmentClause := "Art. 135 (2/3 of Congress present + majority of state legislatures and Mexico City)"
      entrenchmentClause := "None (no textual eternity clause; Art. 135 is self-amendable)"
      judicialReviewClause := "Art. 105 & Art. 107 (Oct. 31, 2024 'supremacía constitucional' reform expressly bars amparo, acciones de inconstitucionalidad, and controversias against constitutional amendments)"
      termLimitClause := "Art. 83: strict single six-year sexenio ('en ningún caso y por ningún motivo podrá volver a desempeñar ese puesto'; amendable via Art. 135)"
      sourceUrl := "https://www.diputados.gob.mx/LeyesBiblio/pdf/CPEUM.pdf" },

    { country := "Brazil (CF/88, Art. 60 §4°)"
      constitutionYear := "1988 (CF/88)"
      amendmentClause := "Art. 60 §2° (3/5 of both Houses of Congresso Nacional in two rounds each)"
      entrenchmentClause := "Art. 60 §4° (explicit cláusulas pétreas: federation, direct/secret/universal/periodic vote, separation of powers, individual rights & guarantees)"
      judicialReviewClause := "Art. 102 I(a) + STF ADI 939 & MS 20.257 (substantive judicial review of PECs/ECs; rejects 'dupla revisão' / double revision)"
      termLimitClause := "Art. 14 §5° (EC 16/1997): two consecutive four-year terms (not listed in Art. 60 §4°)"
      sourceUrl := "https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm" },

    { country := "Colombia (CP 1991, Art. 374–379 + Substitution Doctrine)"
      constitutionYear := "1991 (CP 1991; AL 02/2015)"
      amendmentClause := "Art. 374–379 (Acto Legislativo: absolute majority in second of two consecutive legislative periods; or referendum / Constituent Assembly)"
      entrenchmentClause := "Judicial entrenchment via Substitution Doctrine (Corte Constitucional C-551/2003, C-141/2010): Congress may amend but not substitute defining democratic axes"
      judicialReviewClause := "Art. 241 num. 1 & Corte Constitucional C-551/2003, C-141/2010 (substantive review of constitutional amendments under competence-to-amend / substitution doctrine)"
      termLimitClause := "Art. 197 (Acto Legislativo 02/2015): single four-year term, entrenched against ordinary Congressional amendment (requires referendum or Constituent Assembly)"
      sourceUrl := "https://www.constituteproject.org/constitution/Colombia_2015" },

    { country := "Chile (CPR, Art. 127–129)"
      constitutionYear := "1980 (CPR; Law 21.481 of 2022)"
      amendmentClause := "Art. 127–129 (Law 21.481 of 2022: 4/7 quorum of sitting members in both Chambers)"
      entrenchmentClause := "None (no textual eternity clause; Chapter XV Art. 127–129 is self-amendable)"
      judicialReviewClause := "Art. 93 num. 3 (Tribunal Constitucional exercises procedural-only review of constitutional reform bills, not substantive review)"
      termLimitClause := "Art. 25: four-year presidential term, no immediate re-election (amendable via Art. 127)"
      sourceUrl := "https://www.bcn.cl/leychile/navegar?idNorma=242302" },

    { country := "Argentina (CN, Art. 30 + Art. 99 inc. 3 DNU)"
      constitutionYear := "1853 (1994 Reform, CN)"
      amendmentClause := "Art. 30 (2/3 of Congress declares necessity of reform + elected Convención Constituyente)"
      entrenchmentClause := "None (no textual eternity clause; Art. 30 expressly permits reform 'en el todo o en cualquiera de sus partes')"
      judicialReviewClause := "CSJN Schiffrin (2017) & Fayt (1999) (broad deference to Constituent Convention; no textual substantive amendment veto)"
      termLimitClause := "Art. 90: two consecutive four-year terms, eligible again after one-term interval (amendable via Art. 30)"
      sourceUrl := "https://servicios.infoleg.gob.ar/infolegInternet/anexos/0-4999/804/norma.htm" },

    { country := "El Salvador (Const. 1983, Art. 248 + Art. 152/154 + 2021 Sala)"
      constitutionYear := "1983 (2021 Sala Crisis)"
      amendmentClause := "Art. 248 (simple majority in first Legislative Assembly + 2/3 ratification in the next Legislative Assembly)"
      entrenchmentClause := "Art. 248 inc. 4 (explicit cláusula pétrea: form and system of government, territory, and alternation in the Presidency cannot be reformed)"
      judicialReviewClause := "Art. 174 & Art. 183 + Sala de lo Constitucional Res. 1-2021 (Sept. 3, 2021) (after May 1, 2021 removal of 5 magistrates, replacement Sala reinterpreted Art. 152 ord. 1° to permit immediate re-election)"
      termLimitClause := "Art. 152 ord. 1°, Art. 154 & Art. 248 inc. 4 (textual entrenched alternation ban, neutralized in practice by Sala Res. 1-2021)"
      sourceUrl := "https://www.constituteproject.org/constitution/El_Salvador_2014" },

    { country := "Canada (Constitution Act 1982, s. 38–49 + s. 33)"
      constitutionYear := "1867 / 1982 (Constitution Act, 1982)"
      amendmentClause := "Part V, ss. 38–49 (general 7/50 formula s. 38; unanimous consent of Parliament + all 10 provincial legislatures under s. 41)"
      entrenchmentClause := "s. 41(e) (amending formula Part V itself entrenched under unanimity) & s. 41(d) (Supreme Court composition)"
      judicialReviewClause := "Supreme Court of Canada, Reference re Senate Reform [2014] 1 S.C.R. 704 (substantive judicial review enforcing Part V architecture); s. 33 Notwithstanding Clause allows 1-step legislative override of Charter ss. 2 & 7–15"
      termLimitClause := "Westminster parliamentary system (no executive term limit; s. 4 limits House of Commons / legislatures to 5 years)"
      sourceUrl := "https://laws-lois.justice.gc.ca/eng/const/" },

    { country := "Peru (Const. 1993, Art. 206 + Art. 137)"
      constitutionYear := "1993"
      amendmentClause := "Art. 206 (absolute majority of Congress + referendum, or 2/3 of Congress in two consecutive ordinary legislative sessions)"
      entrenchmentClause := "None (no textual eternity clause; Art. 206 is self-amendable)"
      judicialReviewClause := "Art. 200–202 (Tribunal Constitucional reviews statutes and decrees; no textual substantive veto over enacted Art. 206 constitutional reforms)"
      termLimitClause := "Art. 112 (Law 27365 of 2000): five-year term, no immediate re-election (amendable via Art. 206)"
      sourceUrl := "https://www.constituteproject.org/constitution/Peru_2021" },

    { country := "Uruguay (Const. 1967, Art. 331)"
      constitutionYear := "1967 (2004 Reform)"
      amendmentClause := "Art. 331 (multi-track reform including 2/3 of General Assembly + mandatory plebiscite; permits total or partial reform)"
      entrenchmentClause := "None (no textual eternity clause; Art. 331 expressly states the Constitution 'podrá ser reformada, total o parcialmente')"
      judicialReviewClause := "Art. 256–261 (Suprema Corte de Justicia reviews statutes ['leyes'], not substantive constitutional amendments)"
      termLimitClause := "Art. 152: five-year term, no immediate re-election (must wait one full term; amendable via Art. 331)"
      sourceUrl := "https://www.impo.com.uy/bases/constitucion/1967-1967" },

    { country := "Costa Rica (Const. 1949, Art. 195–196 + Sala IV)"
      constitutionYear := "1949"
      amendmentClause := "Art. 195–196 (partial reform: 2/3 of Legislative Assembly in two consecutive legislatures; general reform: Constituent Assembly)"
      entrenchmentClause := "Judicial entrenchment via Sala Constitucional (Sala IV) Votos 2003-2771 & 2010-13313 (derived Art. 195 power cannot alter fundamental principles or rights)"
      judicialReviewClause := "Art. 10 & Sala IV Votos 2003-2771, 2010-13313 (substantive judicial review enforcing derived vs. original constituent power boundary)"
      termLimitClause := "Art. 132 inc. 1 (restored by Sala IV Voto 2003-2771): four-year term, non-consecutive re-election after 8-year interval"
      sourceUrl := "https://www.constituteproject.org/constitution/Costa_Rica_2020" },

    { country := "Panama (Const. 1972, Art. 313–314 + Art. 55)"
      constitutionYear := "1972 (2004 Reform)"
      amendmentClause := "Art. 313–314 (absolute majority in two consecutive National Assemblies, or one Assembly + referendum, or Constituent Assembly)"
      entrenchmentClause := "None (no textual eternity clause; Art. 313–314 are self-amendable)"
      judicialReviewClause := "Art. 206 num. 1 (Corte Suprema de Justicia reviews laws and decrees, not substantive constitutional amendments)"
      termLimitClause := "Art. 178: five-year term, no re-election for two immediately following terms (amendable via Art. 313)"
      sourceUrl := "https://www.constituteproject.org/constitution/Panama_2004" },

    { country := "Ecuador (Const. 2008, Art. 441–444 + Art. 164–166)"
      constitutionYear := "2008 (Montecristi)"
      amendmentClause := "Art. 441–444 (Enmienda: 2/3 National Assembly or referendum; Reforma parcial: Assembly + referendum; Constituent Assembly for total change)"
      entrenchmentClause := "Art. 441–442 (explicitly prohibits Enmienda and Reforma parcial from altering State fundamental structure, restricting rights, or altering amendment procedure)"
      judicialReviewClause := "Art. 443 (mandatory prior binding dictamen previo by Corte Constitucional policing which amendment pathway applies)"
      termLimitClause := "Art. 114 & Art. 144 (2018 referendum): two four-year terms (consecutive or non-consecutive)"
      sourceUrl := "https://www.constituteproject.org/constitution/Ecuador_2021" },

    { country := "Paraguay (Const. 1992, Art. 289–290)"
      constitutionYear := "1992"
      amendmentClause := "Art. 289–290 (Art. 289 Reforma: 2/3 of both Chambers convenes Convención Nacional Constituyente; Art. 290 Enmienda: absolute majority + referendum)"
      entrenchmentClause := "None (no textual eternity clause binding Art. 289 Reforma; Art. 290 Enmienda excludes core structural topics, but Art. 289 Convención Constituyente is unconstrained)"
      judicialReviewClause := "Art. 260 (Sala Constitucional of CSJ exercises no substantive review over an Art. 289 Reforma)"
      termLimitClause := "Art. 229: single five-year term, no re-election under any circumstance (changeable only via Art. 289 Reforma)"
      sourceUrl := "https://www.constituteproject.org/constitution/Paraguay_2011" },

    { country := "Dominican Republic (Const. 2015, rev. 2024, Art. 268–272 Cláusula Pétrea)"
      constitutionYear := "2015 (rev. Oct. 2024)"
      amendmentClause := "Art. 270–272 (2/3 of Asamblea Nacional Revisora + mandatory approving referendum under Art. 272 for rights, nationality, or reform procedures)"
      entrenchmentClause := "Art. 268 (explicit cláusula pétrea: form of government must always be civil, republican, democratic, and representative; 2024 reform added Art. 124 term-limit rules)"
      judicialReviewClause := "Art. 185 (Tribunal Constitucional enforces constitutional supremacy and Art. 268 limits)"
      termLimitClause := "Art. 124 & Art. 268 (rev. Oct. 2024): two consecutive four-year terms, never eligible again (entrenched by 2024 reform)"
      sourceUrl := "https://www.constituteproject.org/constitution/Dominican_Republic_2015" },

    { country := "Bolivia (Const. 2009, Art. 411 + Art. 168 + 2017 TCP)"
      constitutionYear := "2009 (CPE; 2017 TCP Crisis)"
      amendmentClause := "Art. 411.II (partial reform: 2/3 of Plurinational Legislative Assembly + constitutional referendum); Art. 411.I (total reform: Constituent Assembly)"
      entrenchmentClause := "Art. 411.I (fundamental bases, rights, duties, guarantees, and supremacy entrenched against ordinary legislative reform)"
      judicialReviewClause := "Art. 196 & TCP Sentencia Constitucional Plurinacional 0084/2017 (Nov. 28, 2017) (TCP invoked ACHR Art. 23 to waive Art. 168 term limits despite 2016 referendum; later reversed by TCP DCP 1010/2023)"
      termLimitClause := "Art. 168 (two consecutive five-year terms, reaffirmed in Feb. 2016 referendum; bypassed by TCP SCP 0084/2017)"
      sourceUrl := "https://www.constituteproject.org/constitution/Bolivia_2009" },

    { country := "Guatemala (Const. 1985, Art. 277–281 Cláusula Pétrea)"
      constitutionYear := "1985 (1993 Reform)"
      amendmentClause := "Art. 277–280 (2/3 of Congress + popular referendum; Art. 278 requires Asamblea Nacional Constituyente for core rights)"
      entrenchmentClause := "Art. 281 (Artículos no reformables: explicit cláusula pétrea protecting republican democratic form, Art. 187 no-reelection, and Art. 281 itself)"
      judicialReviewClause := "Art. 268 & Art. 272 (Corte de Constitucionalidad enforces constitutional supremacy and Art. 281 non-reformability)"
      termLimitClause := "Art. 187 & Art. 281: absolute single four-year term ban ('en ningún caso podrá volver a desempeñarlo'), explicitly entrenched under Art. 281"
      sourceUrl := "https://www.constituteproject.org/constitution/Guatemala_1993" },

    { country := "Honduras (Const. 1982, Art. 373–374 + 2015 Sala)"
      constitutionYear := "1982 (2012/2015 Sala Crisis)"
      amendmentClause := "Art. 373 (2/3 of National Congress in two consecutive ordinary legislative sessions)"
      entrenchmentClause := "Art. 374 (explicit cláusula pétrea: prohibits amending Art. 374 itself, form of government, territory, presidential period, and Art. 239 re-election ban)"
      judicialReviewClause := "Art. 313, Art. 316 & CSJ Sala de lo Constitucional RI-1343-2014 / RI-0243-2015 (April 22, 2015) (after Dec. 2012 Congressional removal of 4 of 5 magistrates, replacement Sala declared Art. 239 & Art. 374 inapplicable)"
      termLimitClause := "Art. 239 & Art. 374 (textual entrenched single-term ban, neutralized by 2015 Sala Constitucional ruling)"
      sourceUrl := "https://www.constituteproject.org/constitution/Honduras_2013" },

    { country := "Nicaragua (Const. 1987, Art. 191–195)"
      constitutionYear := "1987 (2014 Reform)"
      amendmentClause := "Art. 191–195 (partial reform: 60% of National Assembly in two legislatures; total reform: 2/3 to convene Constituent Assembly)"
      entrenchmentClause := "None (no textual eternity clause; Art. 191–195 are self-amendable)"
      judicialReviewClause := "Art. 187 & CSJ Sentencia 504/2009 (no independent substantive judicial review blocking constitutional amendments)"
      termLimitClause := "Art. 147 (2014 reform abolished presidential term limits following CSJ 504/2009; indefinite re-election)"
      sourceUrl := "https://www.constituteproject.org/constitution/Nicaragua_2014" },

    { country := "Venezuela (Const. 1999, Art. 340–349 Constituent Assembly)"
      constitutionYear := "1999 (2009 Amendment)"
      amendmentClause := "Art. 340–349 (Enmienda Art. 340, Reforma Art. 342, and Asamblea Nacional Constituyente Art. 347–349 convened by 2/3 Assembly, President, or 15% voters)"
      entrenchmentClause := "None (no textual eternity clause binding Art. 347–349; Art. 349 bars constituted powers from impeding the Asamblea Nacional Constituyente)"
      judicialReviewClause := "Art. 336 & Art. 349 (TSJ Sala Constitucional defers to original constituent power under Art. 349; no substantive veto over Constituent Assembly)"
      termLimitClause := "Art. 230 (Amendment No. 1 of Feb. 15, 2009): six-year term, indefinite re-election"
      sourceUrl := "https://www.constituteproject.org/constitution/Venezuela_2009" },

    { country := "Cuba (Const. 2019, Art. 226–229 Cláusula Pétrea)"
      constitutionYear := "2019"
      amendmentClause := "Art. 226–228 (2/3 of Asamblea Nacional del Poder Popular, plus referendum for total reform or structural/rights changes)"
      entrenchmentClause := "Art. 229 (explicit cláusula pétrea: irrevocability of socialist system under Art. 4 and Art. 16(a) non-negotiation under foreign coercion)"
      judicialReviewClause := "Art. 108(c) (National Assembly itself decides constitutionality; no independent constitutional court with substantive review of amendments)"
      termLimitClause := "Art. 126: President of the Republic limited to two consecutive five-year terms (not listed in Art. 229)"
      sourceUrl := "https://www.constituteproject.org/constitution/Cuba_2019" },

    { country := "Haiti (Const. 1987/2011, Art. 282–284 Cláusula Pétrea)"
      constitutionYear := "1987 (2011/2012 Amendment)"
      amendmentClause := "Art. 282–284 (two-legislature 2/3 of each Chamber; Art. 284.3 prohibits amendment by referendum)"
      entrenchmentClause := "Art. 284.4 (explicit cláusula pétrea: 'Nulle révision de la Constitution ne peut porter atteinte au caractère démocratique et républicain de l'État')"
      judicialReviewClause := "Art. 190 bis (2011 amendment textually creates Conseil Constitutionnel; DE FACTO CAVEAT: never constituted in practice — modeled strictly on written text)"
      termLimitClause := "Art. 134-3: five-year term, non-consecutive re-election (maximum two terms total, never consecutive)"
      sourceUrl := "https://www.constituteproject.org/constitution/Haiti_2012" },

    { country := "Jamaica (Const. 1962, s. 49)"
      constitutionYear := "1962 (Independence)"
      amendmentClause := "s. 49(2)–(4) (entrenched: 2/3 of both Houses; deeply entrenched including s. 49: 2/3 of both Houses + referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 49 is self-amendable via its own deeply entrenched procedure)"
      judicialReviewClause := "s. 2 & s. 49 (courts enforce procedural manner-and-form compliance; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (s. 64 limits Parliament to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Jamaica_2015" },

    { country := "Trinidad & Tobago (Const. 1976, s. 54)"
      constitutionYear := "1976 (Republic)"
      amendmentClause := "s. 54(2)–(3) (deeply entrenched provisions including s. 54 require 3/4 of House of Representatives + 2/3 of Senate)"
      entrenchmentClause := "None (no textual eternity clause; s. 54 is self-amendable via 3/4 House + 2/3 Senate)"
      judicialReviewClause := "s. 2 & s. 54 (courts review procedural compliance with s. 54 thresholds; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary republic (s. 68 limits Parliament to 5 years; President s. 33 two 5-year terms; no PM term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Trinidad_and_Tobago_2007" },

    { country := "Barbados (Const. 1966, s. 49)"
      constitutionYear := "1966 (2021 Republic Amendment)"
      amendmentClause := "s. 49(2) (entrenched provisions including s. 49, rights, and judiciary require 2/3 of all members of both Houses)"
      entrenchmentClause := "None (no textual eternity clause; s. 49 is self-amendable via 2/3 of both Houses)"
      judicialReviewClause := "s. 1 & s. 49 (CCJ/domestic courts enforce procedural compliance with s. 49; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary republic (s. 61 limits Parliament to 5 years; ceremonial President 2 terms; no PM term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Barbados_2007" },

    { country := "Bahamas (Const. 1973, Art. 54)"
      constitutionYear := "1973 (Independence)"
      amendmentClause := "Art. 54(2)–(3) (deeply entrenched provisions including Art. 54 require 3/4 of both Houses + referendum)"
      entrenchmentClause := "None (no textual eternity clause; Art. 54 is self-amendable via 3/4 of both Houses + referendum)"
      judicialReviewClause := "Art. 2 & Art. 54 (courts enforce procedural compliance with Art. 54; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (Art. 66 limits Parliament to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Bahamas_1973" },

    { country := "Belize (Const. 1981, s. 69 + Bowen Basic Structure)"
      constitutionYear := "1981 (Independence)"
      amendmentClause := "s. 69(3)–(4) (Schedule 2 entrenched provisions require 3/4 of House of Representatives + 90-day waiting period)"
      entrenchmentClause := "Judicial entrenchment via Basic Structure Doctrine (Bowen v. AG [2009] BZSC 2; British Caribbean Bank v. AG [2012] BZCA 6)"
      judicialReviewClause := "s. 2, s. 69 & Bowen v. Attorney General [2009] / British Caribbean Bank v. AG [2012] (Belize courts invalidate even 3/4 amendments violating basic democratic structure)"
      termLimitClause := "Westminster parliamentary system (s. 84 limits National Assembly to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Belize_2011" },

    { country := "Guyana (Const. 1980, Art. 164)"
      constitutionYear := "1980 (2000–2001 Reforms)"
      amendmentClause := "Art. 164(2) (entrenched provisions require 2/3 of National Assembly, or majority + referendum for deeply entrenched clauses)"
      entrenchmentClause := "None (no textual eternity clause; Art. 164 is self-amendable via deeply entrenched procedure)"
      judicialReviewClause := "Art. 8 & Art. 164 (courts enforce procedural compliance; CCJ AG v. Richardson [2018] CCJ 17 (AJ) upheld Art. 90 term-limit amendment)"
      termLimitClause := "Art. 90(2)–(3) (Act 17 of 2000, upheld by CCJ 2018): two five-year presidential terms"
      sourceUrl := "https://www.constituteproject.org/constitution/Guyana_2016" },

    { country := "Suriname (Const. 1987, Art. 114)"
      constitutionYear := "1987 (1992 Reform)"
      amendmentClause := "Art. 114 (2/3 of National Assembly; if quorum not met, 2/3 of members present in subsequent session)"
      entrenchmentClause := "None (no textual eternity clause; Art. 114 is self-amendable)"
      judicialReviewClause := "Art. 144 (Constitutional Court reviews statutes and treaties against Constitution, not substantive constitutional amendments)"
      termLimitClause := "Art. 90–92 (President elected by National Assembly for 5-year term; no constitutional term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Suriname_1992" },

    { country := "Antigua & Barbuda (Const. 1981, s. 47)"
      constitutionYear := "1981 (Independence)"
      amendmentClause := "s. 47(2)–(5) (deeply entrenched provisions including s. 47 require 2/3 of House of Representatives + 90-day delay + 2/3 referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 47 is self-amendable via its own deeply entrenched procedure)"
      judicialReviewClause := "s. 2 & s. 47 (ECSC/Privy Council review procedural compliance with s. 47; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (s. 60 limits Parliament to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Antigua_and_Barbuda_1981" },

    { country := "Dominica (Const. 1978, s. 42)"
      constitutionYear := "1978 (Independence)"
      amendmentClause := "s. 42(2)–(3) (deeply entrenched provisions including s. 42 require 3/4 of elected House of Assembly members + referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 42 is self-amendable via 3/4 House + referendum)"
      judicialReviewClause := "s. 117 & s. 42 (ECSC/CCJ review procedural compliance with s. 42; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary republic (s. 54 limits Parliament to 5 years; ceremonial President s. 21 two terms; no PM term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Dominica_2014" },

    { country := "Grenada (Const. 1973, s. 39)"
      constitutionYear := "1973 (Independence)"
      amendmentClause := "s. 39(2)–(5) (deeply entrenched provisions including s. 39 require 2/3 of House of Representatives + 90-day delay + 2/3 referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 39 is self-amendable via 2/3 House + delay + referendum)"
      judicialReviewClause := "s. 106 & s. 39 (ECSC/Privy Council review procedural compliance with s. 39; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (s. 52 limits Parliament to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Grenada_1992" },

    { country := "Saint Kitts & Nevis (Const. 1983, s. 38)"
      constitutionYear := "1983 (Independence)"
      amendmentClause := "s. 38(2)–(3) (deeply entrenched provisions including s. 38 and Nevis autonomy require 2/3 of Representatives + 90-day delay + 2/3 referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 38 is self-amendable via 2/3 Representatives + delay + 2/3 referendum)"
      judicialReviewClause := "s. 2 & s. 38 (ECSC/Privy Council review procedural compliance with s. 38; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (s. 47 limits National Assembly to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Saint_Kitts_and_Nevis_1983" },

    { country := "Saint Lucia (Const. 1978, s. 41)"
      constitutionYear := "1978 (Independence)"
      amendmentClause := "s. 41(2)–(6) (deeply entrenched provisions including s. 41 require 3/4 of House of Assembly + 90-day delay + referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 41 is self-amendable via 3/4 House + delay + referendum)"
      judicialReviewClause := "s. 120 & s. 41 (ECSC/CCJ review procedural compliance with s. 41; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (s. 55 limits Parliament to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Saint_Lucia_1978" },

    { country := "Saint Vincent & the Grenadines (Const. 1979, s. 38)"
      constitutionYear := "1979 (Independence)"
      amendmentClause := "s. 38(2)–(3) (deeply entrenched provisions including s. 38 require 2/3 of House of Assembly + 90-day delay + 2/3 referendum)"
      entrenchmentClause := "None (no textual eternity clause; s. 38 is self-amendable via 2/3 House + delay + 2/3 referendum)"
      judicialReviewClause := "s. 101 & s. 38 (ECSC/Privy Council review procedural compliance with s. 38; no substantive basic-structure veto)"
      termLimitClause := "Westminster parliamentary system (s. 48 limits Parliament to 5 years; no Prime Minister term limit)"
      sourceUrl := "https://www.constituteproject.org/constitution/Saint_Vincent_and_the_Grenadines_1979" }
  ]

/-- Theorem 38: `provenance35` covers all 35 OAS sovereign states of the Americas. -/
theorem provenance35_length_eq_35 : provenance35.length = 35 := rfl

/--
  Theorem 39: Every single one of the 35 countries in `provenance35` has
  non-empty `country`, `constitutionYear`, `amendmentClause`,
  `entrenchmentClause`, `judicialReviewClause`, `termLimitClause`, and `sourceUrl`.
-/
theorem provenance35_all_nonempty :
    provenance35.all CountryProvenance.isComplete = true := by
  simp [provenance35, CountryProvenance.isComplete]

/--
  Theorem 40: Exact 1-to-1 name alignment between `provenance35` and
  `fullHemisphere35Catalog` (zero missing or mismatched sovereign states).
-/
theorem provenance35_matches_hemisphere35_names :
    provenance35.map (·.country) = fullHemisphere35Catalog.map (·.country) := rfl

end GodelAmericas
