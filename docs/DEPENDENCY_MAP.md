# Monograph Dependency Map & Architecture

## 1. Cross-Paper Dependency DAG

```text
                ┌─────────────────────┐
                │       Paper I       │  Admissible data, CM theta jets,
                │    (Theorem A)      │  elementary divisors, seesaw & size
                └──────────┬──────────┘
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
┌─────────────────────────┐ ┌─────────────────────────┐
│        Paper II         │ │        Paper IV         │
│ Local Harmonic Analysis │ │ Arithmetic Congruences  │
│ (DS, Bessel, Frames)    │ │ (Galois, Selmer, Ribet) │
└────────────┬────────────┘ └────────────┬────────────┘
             │                           │
             ▼                           │
┌─────────────────────────┐              │
│        Paper III        │              │
│ Global Harmonic Analysis│              │
│      (Theorem B)        │              │
└────────────┬────────────┘              │
             │                           │
             └─────────────┬─────────────┘
                           ▼
                ┌─────────────────────┐
                │       Paper V       │  Exchange, chain determinants,
                │  (Theorem C, GRH,   │  auxiliary forms, one-lift height,
                │        RH)          │  Landau criterion → GRH & RH
                └─────────────────────┘
```

### Acyclicity Invariants
- **Paper I** has **zero** logical dependencies on Papers II–V.
- **Paper II** depends **only** on Paper I.
- **Paper III** depends **only** on Papers I–II.
- **Paper IV** depends **only** on Paper I.
- **Paper V** combines Papers I–IV to prove Theorem C, deduce the one-sided prime-sum bound, and establish unconditional **GRH** and **RH**.
- Within every paper, all definitions, lemmas, propositions, theorems, and corollaries appear in **strict bottom-up order** (no circular dependencies; every symbol is defined before use).

## 2. Lean 4 Provenance

All five papers correspond faithfully to the Lean 4 formalization:
- Repository: [`https://github.com/lsernau/grh-lean`](https://github.com/lsernau/grh-lean)
- Commit: `72fead10` (published 25 November 2026)
- Toolchain: Lean `v4.35.0`, Mathlib commit `56a00585`
- Reading guide: [`https://github.com/lsernau/grh-lean/blob/main/grh/GUIDE.md`](https://github.com/lsernau/grh-lean/blob/main/grh/GUIDE.md)
- Announcement: [`https://alpo.ge/remark.pdf`](https://alpo.ge/remark.pdf) (L. Alpöge, 20 November 2026)

For detailed section-to-module tables, consult **Appendix A** of each paper.
