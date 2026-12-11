import GodelAmericas

/-!
# Trusted Computing Base (TCB) Axiom Audit

Runs Lean's kernel `#print axioms` command on headline theorems in `godel-americas`
to certify that NO theorem depends on `sorryAx`, `Lean.ofReduceBool`,
`Lean.trustCompiler`, or any custom axioms.

Run via:
```bash
lake env lean GodelAmericas/VerifyAxioms.lean
```
-/

#print axioms GodelAmericas.full_hemisphere_35_census
#print axioms GodelAmericas.brazil_safe_against_autocracy
#print axioms GodelAmericas.brazil_double_revision_opens_godel_loophole
#print axioms GodelAmericas.el_salvador_court_capture_pathway
#print axioms GodelAmericas.bolivia_2017_tcp_indefinite_reelection
#print axioms GodelAmericas.honduras_2015_court_capture_parallel
#print axioms GodelAmericas.belize_bowen_basic_structure_safe
#print axioms GodelAmericas.veto_minority_blocks_amendment
#print axioms GodelAmericas.us_art_v_minimum_quorum_present_rule
#print axioms GodelAmericas.godel_step1_threshold_collapse
#print axioms GodelAmericas.electoral_safety_theorem
#print axioms GodelAmericas.comparative_term_limit_quad_synthesis
#print axioms GodelAmericas.provenance35_length_eq_35
#print axioms GodelAmericas.provenance35_all_nonempty
#print axioms GodelAmericas.provenance35_matches_hemisphere35_names
