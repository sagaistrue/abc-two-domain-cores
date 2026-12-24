# Two-Domain Cores, Operators, and the Maximum-Quality Criterion for abc: A Window-Closing Criterion Isomorphic to the open Paper

**Author:** sagaistrue · **Writing and checking assistant:** Doubao (AI) · **Version:** V10 · **Date:** 2026-12-24

> This repository carries the Lean 4 formal ledger and the V10 manuscript for the abc paper. V9 revised the claim under review (the criterion is proved, not abc itself); V10 adds the position classification on the golden chain, narrows the open leg to one named proposition R′ and syncs the ledger. The manuscript record lives in the preprint server and the Zenodo deposits listed below; this repo is the public code and verification entry point.

## Overview

The paper takes the Reyssat record vertex

$$(a,b,c)=(2,\ 3^{10}\cdot 109,\ 23^{5})=(2,\ 6436341,\ 6436343)$$

as an origin rather than a numerical accident, and reads

$$q_0=\frac{\ln c}{\ln\operatorname{rad}(abc)}=\frac{\ln 6436343}{\ln 15042}=1.6299116841270482$$

as a structural quantity. In the two-domain core $\{2,3\}$, the prime 2 occupies the only even slot and supplies the arena instead of competing; 3 is the folding slot of the odd domain; every other prime is an operator that pays the rad tax factor by factor. Operator admission is the identity $dq/d\ln r=-q/\ln\operatorname{rad}<0$, so a first-power entrance is pure tax.

On the 3-adic side, 23 is the ten-digit truncation of the fifth root of 2 in $\mathbb Z_3$, whence $v_3(23^5-2)=10$ and $\operatorname{ord}_{3^m}(23)=2\cdot3^{m-1}$; therefore $v_3\ge 10$ iff $k\equiv 5\pmod{39366}$. Depth locking keeps the core support fixed at $q_0\ln(3^9)=16.118$ independently of $k$, so every point with $k>5$ on the 3-orbit is already killed inside the core.

Written as a tax ledger, the criterion $\Theta=\ln c-q_0\ln\operatorname{rad}\ge 0$ collapses to $\rho(b)<46\,c^{\delta}$ with $\delta=1-1/q_0=0.3864698255$; equality holds at $k=5$ with ratio $1.0000003$, because $\delta$ is solved back from that very point. The capacity–demand intersection gives $C=18.246$, $D(k)=0.62991\ln c+6.241$, hence $\ln c_\times=19.058$ and $k_\times=6.08$: $k=5$ lies inside capacity and every $k\ge 7$ exceeds it.

The conclusion is registered in three layers, not merged into one sentence. **Proved (including machine-checked):** the vertex values and the six-digit bracket for $q_0$, 3-adic depth locking with period $39366$, the skeleton-free identity of the criterion $\rho(b)\ge\operatorname{rad}(a)\operatorname{rad}(c)\,b\,c^{-1/q_0}$, the fact that inside this family's skeleton the four criteria hold at $k=5$ alone, and the second and third quality groups falling below $q_0$ (ratios $0.9742$, $0.9160$). **Classification criteria (personal-experience, not theorems):** authorisation, economy, concentration. **Registration (one named proposition, not a theorem):** $R'$, the stock monotonicity of the jump tax. Its two ends are the pointwise per-$k$ inequality $\rho(23^k-2)<46\cdot23^{k\delta}$ on the single chain and chain uniqueness; when $R'$ holds, $\sup q=q_0$ over the global domain and the exclusion of mixed-power skeletons follow. The position classes are sorted by H5 (a classification criterion). The constant form $c\le C\cdot\operatorname{rad}$ is strictly stronger than abc and has been refuted by the family $(1,2^{4374}-1,2^{4374})$, so it lies in none of the three layers.

## Repository layout

| Path | Contents |
|---|---|
| `lean/` | Lean 4 source: main ledger `AbcCore.lean`, tax-lemma layer `AbcTax.lean`, trust-base check `Verify.lean`, toolchain and reproduce notes |
| `manuscript/` | V10 manuscript: English source `.md`, Chinese source `.md`, English and Chinese PDF |
| `disclosure/` | Bilingual AI-use disclosure, 5 pages: `AI-use-disclosure_V10.pdf` / `.md` is current (version, title and ledger count brought to V10: 110 theorem / 37 def, `omega` counted on `rad`, the ten section-18 entries recorded; every clause on scope, division of labour and responsibility carried over unchanged from V9); `AI-use-disclosure_V9.*` and `AI-use-disclosure_V8.pdf` are kept for the record |

## Lean formal ledger

**Toolchain:** `leanprover/lean4:v4.38.0-rc2`; mathlib pinned at commit `5318d0d18f53ecc81b2eb95f2ee316198d1e29e5` (see `lean/lakefile.toml`).

| File | Depends on | Scale | Status |
|---|---|---|---|
| `AbcCore.lean` | `import Lean` only, no Mathlib | 110 theorem / 37 def / 11 example / 14 `#eval` | 0 sorry, 0 bare axiom |
| `AbcTax.lean` | Mathlib (`Nat.Prime.Basic`, `Nat.Factorization.Basic`, `List.Nodup`, `BigOperators.Group.Finset.Basic`) + `AbcCore` | 25 theorem / 2 def (`rhoSet`, `depthOf`) | 0 sorry, 0 bare axiom |
| `Verify.lean` | trust-base check | four `does not depend on any axioms` witnesses; the six universal theorems rest on the Lean trust base `[propext, Classical.choice, Quot.sound]`; five `native_decide` witnesses recorded separately | — |

Headline machine-checked facts:

- `rad(2)·rad(6436341)·rad(6436343)=15042` (pairwise coprime); `3^10·109=6436341`, `23^5=6436343`.
- Quality bracket: `1.629911 < q0 < 1.629912`; `q0 < 7/4 ⟺ c^4 < rad^7`.
- 3-adic: `v3(23^5−2)=10`; `ord_{3^m}(23)=2·3^{m−1}`, m=1..6 → 2, 6, 18, 54, 162, 486; `v3≥10` at `k=5, 5+39366, 5+2·39366`; `v3=0` at `k=6`.
- Tax-lemma layer: `radSet_mul` (rad multiplicativity, coprime), `rhoSet_mul` (ρ multiplicativity, coprime), `depthOf_mul` (folding depth additivity, no coprimality needed).
- Golden-chain position (section 18, added 2026-12-24): `13/8 < q0 < 5/3` and `q0 > 34/21`; group #2 sits in the high segment `(13/8, 5/3)`, groups #3 and #4 fall below `13/8`; `rad(1·2400·2401)=210`, `ρ(2400)=80`; `ω(#1,#2,#3,#4)=4,6,8,4`. All comparisons run through the integer criterion `qLtFrac` (no reals). ω is counted on `rad` by trial stripping (`stripP`/`omegaFuel`) because `primesOf` enumerates `List.range (n+1)` and is unusable at the 10^29 scale. The chain converging to Φ, `sup q = q0` and the exclusion of mixed powers stay registered as R′ (stock monotonicity of the jump tax), with H5 sorting the positions; `q0_above_13_8` is the V10 addition.

### Build

```bash
lake exe cache get   # optional, prebuilt oleans matching the pinned toolchain/commit
lake build
```

To verify only the main ledger without fetching Mathlib, replace `lakefile.toml` with `lakefile.core-only.toml`, then `lake build AbcCore`. See `lean/REPRODUCE.md` for the trust-base audit and environment notes.

## Scope and ledger boundary

- The ledger registers only the mechanically checkable layer. The equality of the two sups is registered as a conjecture in the manuscript (open leg R); `survivor_iff_admit` is definitional (`Iff.rfl`), so "candidate seat = this family" is a scope declaration, not an exclusion theorem. The four grades and Criterion Group H are decision criteria, not mathematical propositions, and are not written as theorems in Lean.
- Excluded and counterexample families do not enter the comparison of this family. The vertex column stands on its own and does not compare height with other families.
- Real logarithms are avoided: every comparison of $q_0=\ln c/\ln\operatorname{rad}$ is replaced by an integer-power comparison ($q_0<u/v \iff c^v<\operatorname{rad}^u$).

## Deposits and links

- Preprints.org submission: **Preprints-252104**, manuscript V8.
- Hexagon submission **hexagon:2612.06241v1**: V8 reviewed (changes requested, no specific step named). The V9 revision was resubmitted under the same identifier on Dec 24 2026, 09:39 UTC; source-package SHA-256 `a53bbebdfd1ce63eced259e704ca577ec286211ac0c3cd1c749031647281a338`; the submitted PDF compiled successfully and the package is now awaiting moderator review. The V10 source package (`hexagon_src/main.tex` and `AI-use-disclosure_V10.pdf`) is prepared and compiles clean under both `pdflatex` and `xelatex` with no missing glyphs; resubmission under the same identifier is held until the submission quota allows.
- Related Zenodo records:
  - Strong even partitions: [10.5281/zenodo.25152337](https://doi.org/10.5281/zenodo.25152337)
  - Dynamical mathematics baseline: [10.5281/zenodo.23112581](https://doi.org/10.5281/zenodo.23112581)
  - Mother-prime paper: [10.5281/zenodo.25056470](https://doi.org/10.5281/zenodo.25056470)
  - Collatz paper: [10.5281/zenodo.25105871](https://doi.org/10.5281/zenodo.25105871)
  - Mersenne paper: [10.5281/zenodo.23324431](https://doi.org/10.5281/zenodo.23324431)
  - Open paper: [10.5281/zenodo.24055857](https://doi.org/10.5281/zenodo.24055857)

## AI use

Doubao (AI) was used as a writing and checking assistant: draft wording and bilingual translation, recomputing numerical statements against the formulas, transcribing to Lean 4 and auditing for `sorry`, and adversarial checks on the argument chain with recorded withdrawals and errata. All definitions, theorems, criteria, verdicts, and final judgments are the author's; the AI did not originate any definition, theorem, criterion, or conclusion, did not generate references, and did not decide the submission. The AI is not an author and bears no responsibility for the mathematical content. The six-page bilingual disclosure is attached in `disclosure/`.

---

## 中文说明

本仓库为 abc 论文 V10 的 Lean 4 形式化账本与稿件公开入口。V9 按审稿意见改口径：证明的是判据、不是 abc 本体；V10 新增黄金链位置分类、把开放腿收窄为一条具名待证式 $R'$，并同步账本。论文记录见下方预印本与 Zenodo 归档，仓库负责代码与可核验证明的展示。

**账本**：`AbcCore.lean` 仅依赖 `Lean`，110 theorem / 37 def / 11 example / 14 `#eval`，0 sorry、0 裸公理；`AbcTax.lean` 依赖 Mathlib 与主账本，25 theorem / 2 def，0 sorry、0 裸公理；`Verify.lean` 做信任基核验。工具链 `leanprover/lean4:v4.38.0-rc2`，mathlib 钉在提交 `5318d0d…`。

**范围边界**：账本只登记可机械核验的一层；两 sup 相等与混合幂全域排除在正文登记为一条具名待证式 $R'$（跳步税的存量单调性），链位由分类判据 H5 分档；`survivor_iff_admit` 是定义直读（`Iff.rfl`），故“候选席 = 本族”是范围声明、不是排除定理；四档与判据组 H 是判定标准、不是数学命题，不写成 Lean 定理。

**AI 使用**：Doubao 仅作写作与核查助手；全部定义、定理、判据、落档与最终判断归作者；AI 不署名、不担责；双语披露见 `disclosure/`。
