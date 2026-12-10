# godel-americas

A pure **Lean 4.36.0** formalization of **Kurt Gödel's 1947 Constitutional Loophole** and comparative legal pathways to autocracy across **8 Constitutions of the Americas**.

- **Zero external dependencies** (no Mathlib — pure Lean 4 core)
- **Zero `sorry`**, **zero `native_decide`**
- **Inductive transition system + unbounded-horizon safety proofs** verified directly by the Lean 4 kernel

## Background

In December 1947, while preparing for his U.S. citizenship exam, logician Kurt Gödel told Oskar Morgenstern and Albert Einstein that he had discovered a "logical-legal contradiction" in the U.S. Constitution: **Article V** governs constitutional amendment, yet Article V does not entrench itself against self-amendment. A coalition can therefore legally amend Article V in Step 1 (lowering the amendment threshold and stripping constraints) and enact an autocracy in Step 2.

`godel-americas` formalizes this self-amendment mechanism as an executable and inductive constitutional state machine (`GodelAmericas/Kernel.lean`), models 8 real constitutions across the Americas with real article citations (`GodelAmericas/Americas.lean`), and proves 16 comparative theorems (`GodelAmericas/Theorems.lean`).

## Architecture

| File | Purpose |
| :--- | :--- |
| `GodelAmericas/Kernel.lean` | Formal `Constitution` structure, `ConstState`, 7 `LegalMove` transitions, `ReachableIn` / `Reachable`, trace soundness (`runTrace_sound`), exact `iff` characterizations (`godel_loophole_iff`, `one_step_capture_iff`), and the unbounded-horizon `constitutional_safety_theorem`. |
| `GodelAmericas/Americas.lean` | Concrete constitutional models with article citations for the United States, Mexico, Brazil (plus the Art. 60 §4° *dupla revisão* counterfactual), Colombia, Chile, Argentina, El Salvador, and Canada. |
| `GodelAmericas/Theorems.lean` | 16 kernel-verified comparative theorems contrasting 1-step capture, 2-step Gödel self-amendment, court-capture entrenchment bypass, unilateral emergency decrees, and rights overrides. |

## Comparative Summary (Kernel-Verified)

| Country & Instrument | 1-Step Capture | 2-Step Gödel Loophole | Unbounded Autocracy Safety | Notable Structural Mechanism |
| :--- | :---: | :---: | :---: | :--- |
| **United States** (Art. V) | Yes | Yes | No | Art. V is not self-entrenched (Gödel 1947); *Coleman v. Miller* |
| **Mexico** (CPEUM Art. 135, 29, 2024 Art. 105/107) | Yes | Yes | No | Oct. 2024 *supremacía constitucional* bars judicial review of amendments |
| **Brazil** (CF/88 Art. 60 §4°) | No | No | **Proven Safe** | STF treats *cláusulas pétreas* as self-entrenched; counterfactual *dupla revisão* opens 2-step loophole |
| **Colombia** (CP 1991 Art. 374–379) | No | No | **Proven Safe** | Constitutional Court *sustitución de la Constitución* doctrine (C-551/2003, C-141/2010) |
| **Chile** (CPR Art. 127–129) | Yes | Yes | No | 4/7 quorum (Law 21.481); no substantive *cláusulas pétreas* |
| **Argentina** (CN Art. 30 + Art. 99 inc. 3) | Yes | Yes | No | Total reform ("en el todo o en cualquiera de sus partes") + unilateral DNU (Law 26.122) |
| **El Salvador** (Art. 248 + Art. 152/154 + 2021 Sala) | No | No | No (3-step) | Textual *cláusula pétrea* bypassed in 2 steps via court capture + reinterpretation |
| **Canada** (Constitution Act 1982 s. 38–49 + s. 33) | No | No | **Proven Safe** | s. 41(e) unanimity closes Gödel loophole; s. 33 Notwithstanding Clause allows 1-step rights override |

## Building

Requires Lean `v4.36.0` (via `elan`):

```bash
lake build
```

## License

MIT License. See [LICENSE](LICENSE).
