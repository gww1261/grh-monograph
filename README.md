# The Riemann Hypothesis via the Alpöge–Claude Method (Papers I–V)

[![DOI](https://zenodo.org/badge/github/1477934578.svg)](https://doi.org/10.5281/zenodo.24687142) [![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE) [![Lean 4](https://img.shields.io/badge/Lean_4-grh--lean-blueviolet.svg)](https://github.com/lsernau/grh-lean) [![Monograph](https://img.shields.io/badge/Monograph-5_Papers_%7C_661_Pages-brightgreen.svg)](#monograph-overview)

> [!WARNING]
> **Verification Notice:** This monograph is an AI-assisted mathematical exposition prepared in collaboration with Claude Opus 5.5 and Gemini 4 Neon. Although it has undergone automated LaTeX build checks and iterative AI-assisted auditing, it has **not yet been completely verified or independently peer-reviewed by human mathematicians**. Please treat the text as a working draft and verify critical steps directly against the Lean 4 formalization ([`grh-lean`](https://github.com/lsernau/grh-lean)).

A self-contained, strictly acyclic five-paper mathematical monograph (661 pages total) presenting the complete human-readable proof of the **Generalized Riemann Hypothesis (GRH)** and the **Riemann Hypothesis (RH)** via the Alpöge–Claude method, faithfully translated from and cross-indexed to the Lean 4 formalization [`grh-lean`](https://github.com/lsernau/grh-lean) (commit `72fead10`, published 25 November 2026; Lean `v4.35.0`, Mathlib `56a00585`).

- **Author:** Joowon Seo
- **AI Collaboration:** Prepared in collaboration with Claude Opus 5.5 and Gemini 4 Neon
- **Formalization Source:** [`lsernau/grh-lean`](https://github.com/lsernau/grh-lean) · [Reading Guide (`GUIDE.md`)](https://github.com/lsernau/grh-lean/blob/main/grh/GUIDE.md) · [L. Alpöge Announcement (`remark.pdf`)](https://alpo.ge/remark.pdf)
- **DOI:** [`10.5281/zenodo.24687142`](https://doi.org/10.5281/zenodo.24687142)
- **License:** Apache License 2.0 (see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE))

---

## Monograph Overview

The five papers form a **strict directed acyclic graph (DAG)** with zero circular dependencies across papers and strict bottom-up definition-before-use ordering within every paper:

| Paper | Title | Main Result | Depends On | Pages | PDF | Source |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: |
| **Paper I** | *Admissible Data, Grid Objects, and Proof of Theorem A* | **Theorem A** (shortness & integrality of normalised Poincaré images) | — | 92 | [`Paper_I.pdf`](pdf/Paper_I.pdf) | [`papers/Paper_I/`](papers/Paper_I/) |
| **Paper II** | *Local Harmonic Analysis — Discrete-Series Periods, Real Bessel Systems, and Floor-and-Shell Sieves* | Local archimedean & non-archimedean harmonic-analysis bounds | Paper I | 72 | [`Paper_II.pdf`](pdf/Paper_II.pdf) | [`papers/Paper_II/`](papers/Paper_II/) |
| **Paper III** | *Global Harmonic Analysis and Proof of Theorem B* | **Theorem B** (global Bessel-period nonvanishing & lower bound) | Papers I–II | 175 | [`Paper_III.pdf`](pdf/Paper_III.pdf) | [`papers/Paper_III/`](papers/Paper_III/) |
| **Paper IV** | *Arithmetic Congruences — Galois Representations, Tied Selmer Descent, Ribet's Method, and Local Crystalline Losses* | Regular prime / congruence & local-loss bounds | Paper I | 129 | [`Paper_IV.pdf`](pdf/Paper_IV.pdf) | [`papers/Paper_IV/`](papers/Paper_IV/) |
| **Paper V** | *Proof of Theorem C and Deduction of GRH and RH* | **Theorem C**, **GRH**, and **RH** | Papers I–IV | 193 | [`Paper_V.pdf`](pdf/Paper_V.pdf) | [`papers/Paper_V/`](papers/Paper_V/) |

See [`docs/DEPENDENCY_MAP.md`](docs/DEPENDENCY_MAP.md) for the full logical architecture and Lean 4 module correspondence.

---

## Repository Structure

```text
grh-monograph/
├── README.md                  # Monograph overview, badges, disclaimer, and build guide
├── LICENSE                    # Apache License 2.0
├── NOTICE                     # Attribution notice (Anthropic, PBC / grh-lean & Alpöge)
├── CITATION.cff               # Citation metadata (with Zenodo DOI)
├── Makefile                   # Reproducible 3-pass pdflatex build targets
├── .gitignore                 # Ignores LaTeX auxiliary files
├── docs/
│   └── DEPENDENCY_MAP.md      # Cross-paper DAG and Lean 4 correspondence overview
├── pdf/                       # Precompiled, warning-free PDFs (661 pages total)
│   ├── Paper_I.pdf
│   ├── Paper_II.pdf
│   ├── Paper_III.pdf
│   ├── Paper_IV.pdf
│   └── Paper_V.pdf
└── papers/                    # Complete LaTeX sources (90 files)
    ├── Paper_I/
    ├── Paper_II/
    ├── Paper_III/
    ├── Paper_IV/
    └── Paper_V/
```

Every paper includes an **Appendix A** documenting the exact section-by-section and statement-by-statement correspondence with the Lean 4 modules in [`grh-lean`](https://github.com/lsernau/grh-lean) (commit `72fead10`).

---

## Building from Source

### Prerequisites
- A standard TeX Live distribution with `pdflatex` and common AMS/LaTeX packages (`amsmath`, `amssymb`, `amsthm`, `enumitem`, `hyperref`, `booktabs`, `longtable`, `geometry`, `microtype`).

### Build All Five Papers
```bash
make all
```

### Build an Individual Paper
```bash
make paper1   # compiles papers/Paper_I/Paper_I.tex   -> pdf/Paper_I.pdf
make paper2   # compiles papers/Paper_II/Paper_II.tex -> pdf/Paper_II.pdf
make paper3   # compiles papers/Paper_III/Paper_III.tex -> pdf/Paper_III.pdf
make paper4   # compiles papers/Paper_IV/Paper_IV.tex -> pdf/Paper_IV.pdf
make paper5   # compiles papers/Paper_V/Paper_V.tex   -> pdf/Paper_V.pdf
```

### Clean Auxiliary Files
```bash
make clean
```

---

## Verification & Quality Status

- **3-Pass `pdflatex` Verification:** All five papers compile cleanly with **0 errors**, **0 undefined references/citations**, **0 duplicate labels**, **0 rerun warnings**, **0 `hyperref`/`dest` warnings**, and **0 overfull `\hbox` > 5pt**.
- **AI-Assisted Audit (Not Yet Human Peer-Reviewed):** All definitions, lemmas, propositions, theorems, corollaries, proofs, quantifiers, acyclicity invariants, and Appendix A statement orderings across Papers I–V passed 10 consecutive automated zero-defect audit rounds. **Independent human mathematical verification is still ongoing**; readers should cross-check key arguments against the machine-checked Lean 4 proof in [`lsernau/grh-lean`](https://github.com/lsernau/grh-lean).

---

## How to Cite

If you reference this monograph or its LaTeX sources, please cite it using the Zenodo DOI:

```bibtex
@misc{seo2026grhmonograph,
  author       = {Seo, Joowon},
  title        = {The Riemann Hypothesis via the Alp{\"o}ge--Claude Method (Papers I--V)},
  year         = {2026},
  month        = nov,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.24687142},
  url          = {https://doi.org/10.5281/zenodo.24687142},
  note         = {AI-assisted mathematical exposition prepared in collaboration with Claude Opus 5.5 and Gemini 4 Neon, cross-indexed to lsernau/grh-lean (commit 72fead10)}
}
```

---

## Attribution & License

This repository is distributed under the **Apache License 2.0** ([`LICENSE`](LICENSE)). The underlying formal proof in Lean 4 is Copyright 2026 Anthropic, PBC, published at [`https://github.com/lsernau/grh-lean`](https://github.com/lsernau/grh-lean) under Apache License 2.0; see [`NOTICE`](NOTICE) and Appendix A of each paper for full provenance details.
