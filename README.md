# Rudolph's Conjecture (1976) in Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25730769.svg)](https://doi.org/10.5281/zenodo.25730769)

This is my machine-checked proof (Lean 4.34.1) of **Rudolph's Conjecture (1976)**, which states that nontrivial algebraic knots, i.e., links of isolated irreducible complex plane curve singularities, are linearly independent over `ℤ` in the smooth knot concordance group ([Rudolph 1976](https://doi.org/10.1017/S0305004100052233); [Conway, Kim, and Politarczyk 2023, Conjecture 1](https://msp.org/agt/2023/23-2/agt-v23-n2-p04-p.pdf#page=3)).

**I also claim a corollary (Slice–Ribbon for algebraic knot combinations) that follows:** Every smoothly slice signed connected sum of algebraic knots is ribbon. Since every net multiplicity vanishes, the sum decomposes up to smooth isotopy into canceling pairs of knots with their concordance inverses (plus unknots), each of which bounds a classical ribbon disk in `B⁴`.

## Formal Statements

Defined in [`Frontier/RudolphSmooth/Statements.lean`](Frontier/RudolphSmooth/Statements.lean#L112) and proved in [`Frontier/RudolphProof10/Proofs.lean`](Frontier/RudolphProof10/Proofs.lean#L193):

```lean
def Rudolph : Prop :=
  ∀ {n : ℕ} (K : Fin n → Loop) (a : Fin n → ℤ),
    (∀ i, Algebraic (K i)) → (∀ i, ¬ Isotopic (K i) standard) →
    (∀ i j, Isotopic (K i) (K j) → i = j) →
    ∀ {m : ℕ} (idx : Fin m → Fin n) (pos : Fin m → Bool),
    (∀ i, count idx pos i = a i) →
    ∀ k d, HasSum (List.ofFn (occurrence K idx pos)) k → Disk k d → ∀ i, a i = 0

theorem Frontier.RudolphProof10.rudolph :
  Frontier.RudolphSmooth.Rudolph

theorem Frontier.RudolphProof10.independent :
  LinearIndependent ℤ (Frontier.RudolphClassical7Group.value ∘ Frontier.RudolphClassical6Types.knot)
```

## Navigation

| File / Directory | Role |
| :--- | :--- |
| [`Rudolph.lean`](Rudolph.lean) | Root target: typechecks both theorems, expands quantifiers, prints axioms |
| [`FromEmpty.lean`](FromEmpty.lean) | Standalone replay of all 102,537 constants from an empty Lean kernel |
| [`Frontier/RudolphSmooth/Statements.lean`](Frontier/RudolphSmooth/Statements.lean) | Geometric definitions (`Knot`, `Isotopic`, `inverse`, `HasSum`, `Algebraic`, `Disk`, `Rudolph`) |
| [`Frontier/RudolphClassical6Types/Statements.lean`](Frontier/RudolphClassical6Types/Statements.lean) | Irreducible plane curve germs and oriented algebraic knot types |
| [`Frontier/RudolphClassical7Group/Statements.lean`](Frontier/RudolphClassical7Group/Statements.lean) | Smooth concordance quotient group |
| [`Frontier/RudolphAnnulus8M/Statements.lean`](Frontier/RudolphAnnulus8M/Statements.lean) | Equivalence with smooth product-annulus concordance in `[0,1] × S³` |
| [`Frontier/RudolphLimit9/Statements.lean`](Frontier/RudolphLimit9/Statements.lean) | Cyclic-cover homological trace obstruction on the cut-and-capped page |
| [`Frontier/RudolphGlobal10/Statements.lean`](Frontier/RudolphGlobal10/Statements.lean) | Equivariant branched-cover construction on the same capped surface |
| [`Frontier/RudolphProof10/Proofs.lean`](Frontier/RudolphProof10/Proofs.lean) | Final contradiction and main theorems (`cancel`, `rudolph`, `independent`) |
| [`Canon/`](Canon/) | Singular homology, cap duality, and manifold degree background (79 modules) |

## Build & Verify

Requires [`elan`](https://github.com/leanprover/elan) (Linux, macOS, or WSL recommended). [`lean-toolchain`](lean-toolchain) and [`lake-manifest.json`](lake-manifest.json) pin Lean `v4.34.1` and Mathlib.

```sh
lake exe cache get
lake build
lake env lean -Ddebug.skipKernelTC=false -Ddebug.byAsSorry=false -Ddebug.proofAsSorry=false Rudolph.lean
lake env lean --run FromEmpty.lean
```

- Every module compiles with `set_option autoImplicit false` and `set_option warningAsError true`, with ZERO `sorry`, `admit`, `unsafe`, or `partial` declarations.
- Both main theorems depend only on the three axioms: `[propext, Classical.choice, Quot.sound]`.
- [`FromEmpty.lean`](FromEmpty.lean) loads compiled `.olean` declarations with `trustLevel := 0` as untrusted data and replays all 102,537 constants (across 3,952 modules) inside `mkEmptyEnvironment`, finishing with `FROM_EMPTY_PASS`.

## Author & License

**[Fereydoun Memarzanjany](https://www.linkedin.com/in/thraetaona/)** ([@Thraetaona](https://github.com/Thraetaona)). AI tools assisted in developing and formalizing the Lean proofs.

Licensed under [Apache-2.0](LICENSE); see [`NOTICE`](NOTICE) for third-party attributions and [`CITATION.cff`](CITATION.cff) for citation metadata.
