# abc 账本：复现说明

作者 sagaistrue ｜ 助理 Doubao ｜ 2026-12-21（V8：口径与论文 V8 对齐，定理与数值不动）｜ 2026-12-24（追加第十八节：黄金链位置分类，链侧读数）

## 环境

- Lean 工具链：`leanprover/lean4:v4.38.0-rc2`（见 `lean-toolchain`）
- mathlib 提交：`5318d0d18f53ecc81b2eb95f2ee316198d1e29e5`（2026-12-19）

`lakefile.toml` 已把 mathlib 钉在该提交上。原工作副本用的是本机路径依赖 `D:/lean/pkgs/mathlib4`，提交号未入清单，故本包改写为 git 依赖；`lake-manifest.json` 因此不随包发布，由 `lake update` 重新生成。

## 两层依赖

| 文件 | 依赖 | 规模 |
|---|---|---|
| `AbcCore.lean` | 仅 `import Lean`，**不需要 mathlib** | 109 theorem / 37 def / 11 example / 14 #eval，0 sorry，0 裸 axiom |
| `AbcTax.lean` | `Mathlib.Data.Nat.Prime.Basic`、`Mathlib.Data.Nat.Factorization.Basic`、`Mathlib.List.Nodup`、`Mathlib.Algebra.BigOperators.Group.Finset.Basic` + `AbcCore` | 25 theorem / 2 def，0 sorry，0 裸 axiom |

## 构建

```
lake build            # 两个目标，需先取 mathlib
lake build AbcCore    # 只构建主账本（仍需 mathlib 被解析；见下）
```

只验证主账本、且不想取 mathlib：把 `lakefile.core-only.toml` 覆盖为 `lakefile.toml`，再 `lake build AbcCore`。

本机原地重建（git 协议不可用时）：把 `lakefile.local.toml` 覆盖为 `lakefile.toml`，mathlib 走本机路径 `D:/lean/pkgs/mathlib4`；八个依赖包（aesop、batteries、Cli、importGraph、LeanSearchClient、plausible、proofwidgets、Qq）由 `.lake/packages` 提供已编译副本，再 `lake build`。本次 V9 第十八节的核验即在此配置下完成（2151 jobs）。

首次全量构建建议先取预编译缓存：

```
lake exe cache get
lake build
```

mathlib 从源码编译需数小时与十几 GB 内存；`lake exe cache get` 只下载与本工具链、本提交匹配的 oleans。缓存与 `lean-toolchain` 和 `rev` 绑定，本包两者均已固定。

`native_decide` 需要 `set_option trustEvalAsAxioms true`，文件中已设。

## 信任基核验

```
lake env lean Verify.lean
```

实测输出（2026-12-21）：

- `survivor_iff_admit`、`screened_not_survivor`、`vertex_in_domain`、`screened_rows`：`does not depend on any axioms`
- `radSet_mul`、`rhoSet_mul`、`depthOf_mul`：`[propext, Classical.choice, Quot.sound]`（Lean 信任基，非本工程所设）
- `vertex_pred`、`vertex_domain_pred`：依赖 5 条 `native_decide` 见证（`rad_vertex`、`rho_vertex`、`v3_depth`、`vertex_pred` 的 `ax_1_1` 与 `ax_1_2`）

第十八节（2026-12-24 实测，`lake build` 2151 jobs，0 error / 0 warning / 0 sorry）：

- `vertex_in_high_segment`、`second_in_high_segment`、`rad_fourth`：各 2 条 `native_decide` 见证
- `q0_below_5_3`、`q0_above_34_21`、`third_below_13_8`、`fourth_below_13_8`、`fourth_below_3_2`：各 1 条
- `omega_counts`：4 条（四点各一）
- `second_third_below_q0`：合流 4 条（`q0_gt_44_27`、`q0_gt_13_8`、`r2_below`、`r3_below`）

## 与论文的对应

口径与论文 V8 一致：论域从头到尾是全域 → 结构律逐层排除 → 仅剩本族 → 本族顶点即全域最高质量；出局族不进场，不存在第二套 `sup`。

数值结论、四档落档与落点（c）不在此包内，见论文《双域核、算子与 abc 最大质量证明》V8 第 15 节「形式化账本」。本包承担税引理层与过滤域的记账；`sup` 相等的等式由正文的链唯一性承担。