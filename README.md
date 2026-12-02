# Disconnected vs. Connected Lie-Group Integrals of Simply Connected Lie Groups (MathOverflow 462047)

Self-contained Lean 4 formalization and companion AMS LaTeX paper answering [MathOverflow question 462047](https://mathoverflow.net/questions/462047) (*"Commutator-realisable connected simply connected Lie groups"*, posed by David A. Towers in January 2024; cross-posted as [Mathematics Stack Exchange question 4841998](https://math.stackexchange.com/questions/4841998)) in the **negative**, while also resolving **Problem 10.20** of Araújo, Cameron, Casolo, and Matucci (*Bull. Math. Sci.* **9**, 2019, 1950008) in the negative and demonstrating the sharpness of the ambient connectedness hypothesis in **Theorem 5.3** of Siciliano and Towers (*Arch. Math. (Basel)* **126**, 2026, 139–151).

## Mathematical Summary

A *Lie integral* of a finite-dimensional real Lie group $G$ is a Hausdorff, second-countable finite-dimensional real Lie group $H$ together with a smooth injective group homomorphism $f : G \to H$ such that $f(G) = [H, H]$ (allowing $[H, H]$ to be an immersed Lie subgroup). David A. Towers asked whether every connected, simply connected real Lie group $G$ admitting a (possibly disconnected) Lie integral $H$ must also admit a *connected* Lie integral $K$.

We construct a $9$-dimensional nilpotent real Lie group $G$ (diffeomorphic to $\mathbb{R}^9$, in explicit polynomial Malcev coordinates of the second kind) corresponding to the $9$-dimensional $\mathbb{Z}/2\mathbb{Z}$-graded characteristically nilpotent Lie algebra $\mathfrak{g}$ of class $7$ on basis $v_0, \dots, v_8$ with the $11$ nonzero brackets (inspired by Dyer 1970)

$$[v_0, v_1] = v_2,\ [v_0, v_2] = v_3,\ [v_0, v_3] = v_4,\ [v_0, v_4] = v_6,\ [v_0, v_6] = v_7,\ [v_0, v_7] = v_8,$$

$$[v_1, v_2] = v_5,\ [v_1, v_5] = v_7,\ [v_2, v_5] = v_8,\ [v_1, v_4] = v_8,\ [v_2, v_3] = -v_8,$$

and prove:

1. **Disconnected embedded Lie integral** (`admitsIntegral_G9_false`): the diagonal involution $\sigma$ with sign vector $(-1, -1, +1, -1, +1, -1, -1, +1, -1)$ is a smooth involutive automorphism of $G$, and the $2$-component $9$-dimensional Lie group $H = G \rtimes_{\sigma} (\mathbb{Z}/2\mathbb{Z})$ satisfies $[H, H] = G \times \{0\}$ as a closed and open (index-$2$) embedded normal Lie subgroup.
2. **No connected Lie or locally compact Hausdorff integral** (`mathoverflow_462047`, `mathoverflow_462047_strong`): preserving the characteristic lower-central-series and centralizer filtration $G \triangleright F_1 \triangleright F_2 \triangleright F_3 \triangleright F_4' \triangleright F_6 \triangleright F_7 \triangleright F_8 \triangleright 1$ forces every continuous automorphism $\alpha \in \mathrm{Aut}_{\mathrm{cont}}(G)$ to have diagonal sign $\varepsilon(\alpha) \in \{+1, -1\}$, with an additive homomorphism $\tau : \mathrm{Aut}_{\mathrm{cont}}^+(G) \to (\mathbb{R}, +)$, $\tau(\alpha) = (\alpha(e_1(1)))_2$. Given any continuous injective homomorphism $f : G \to K$ onto $[K, K]$ for a connected, locally compact, Hausdorff topological group $K$ (in any universe `Type u`), two applications of the Baire category theorem yield continuity of each conjugation $\alpha_k$ and of $k \mapsto \varepsilon(\alpha_k)$, forcing $\varepsilon \equiv 1$ on connected $K$ and hence $\tau(\alpha_y) = 0$ for all $y \in [K, K] = f(G)$, contradicting $\tau(\alpha_{f(e_0(1))}) = 1$.
3. **Lie-group vs. Lie-algebra integrability** (ACCM Problem 10.20): every derivation of $\mathfrak{g}$ is strictly lower-triangular ($\dim \mathrm{Der}(\mathfrak{g}) = 14$), so $\mathfrak{g}$ is characteristically nilpotent and admits no Lie-algebra integral (Leger–Tôgô 1959), even though its connected simply connected Lie group $G$ admits the Lie-group integral $H$.

## Repository Layout

- `Mathoverflow462047.lean` — complete Lean 4 proof (1,545 lines, 11 minimal Mathlib imports, zero `sorry`, strictly standard axioms `[propext, Classical.choice, Quot.sound]`).
- `Challenge.lean`, `Solution.lean`, `comparator.json` — standalone problem specification (59 lines) and solution entry point for independent kernel verification via [`comparator`](https://github.com/leanprover/comparator) (with `enable_nanoda: true`), verifying `Mathoverflow462047.mathoverflow_462047` and `Mathoverflow462047.mathoverflow_462047_strong`.
- `paper/mathoverflow_462047.tex`, `paper/mathoverflow_462047.pdf` — self-contained AMS LaTeX paper with complete proofs, explicit derivation-algebra computation for ACCM Problem 10.20, and exact declaration-level alignment.
- `formalization.yaml` — Palomar schema `v0.4` metadata record.

## Building and Verification

Requires [`elan`](https://github.com/leanprover/elan) (uses `leanprover/lean4:v4.35.0-rc2` from `lean-toolchain`):

```bash
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

## Authors and License

- **Authors**: Shubham Milind Phal and Gemini (Google DeepMind)
- **License**: Apache License 2.0 (`LICENSE`). Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate).
