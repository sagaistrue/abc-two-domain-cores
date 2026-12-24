# AI 使用披露声明

**稿件**：双域核、算子与 abc 最大质量判据：与 open 篇同构的窗口关闭判据  
**版本**：V10　**日期**：2026-12-24　**作者**：sagaistrue  
**随稿文件**：中文稿（PDF／Markdown）、英文稿（PDF／Markdown）、Lean 源码包 `abc-lean-source-V10.zip`  

**V10 说明**。本版加一节、收窄一处登记、同步一本账，数值结论一个不动。新增「黄金链的位置分类」一节：四个记录点的连分数前四阶逐字落在黄金链 1/1、2/1、3/2、5/3 上，第五阶分叉，q₀ 落在链上唯一没有收敛子的段 (13/8, 5/3)——顶点不是链上某一阶，它是链的一次跳步。跳步的代价记成存量：分母离开加法链即引入 3³=27（或偶核的 2¹⁰ 深幂），rad 抬一格且只进不出，按 q₀ ln r 记账且无回冲项。据此新增断言 D（可机检：四点分段落位、段内无链点、ω 反序），判据组新增 H5（链位，个人经验分类判据，非定理），开放腿 R 由「混合幂全域未判定」收窄为具名待证式 R′（跳步税的存量单调性），混合幂骨架的全域排除记为 R′ 的直接推论、不再单列。形式化账本同步：新增十条 §18 记录（100 → 110 theorem、34 → 37 def），ω 改在 rad 上计；分类判据仍不写成定理，账本里也没有对应条目。AI 的使用范围、逐环节分工与责任划分与 V9 完全一致，本声明未改动其中任何一条。

**V9 说明（历史记录）**。本版按 hexagon:2612.06241v1 的审稿意见改口径：证明对象由 abc 本体收紧为判据，全域最优性改为登记项。AI 的使用范围、逐环节分工与责任划分与 V8 完全一致，本声明未改动其中任何一条；改的只有随稿标识（标题、版本、日期、源码包名）与账本计数（92 → 100 theorem，新增的八条为第二、第三质量组的整数不等式机检与其读数）。新增的“断言篇”把可证项、个人经验分类判据、开放腿三者分开登记，这一分层是本版对披露的直接含义：账本里能机检的只是第一层，另两层明确不是定理。

本声明是正文末尾那行注记（"部分内容由豆包工作 AI 生成"）的完整展开，供 OSF 预印本与后续投稿使用。若目标期刊另有模板，以期刊模板为准，内容不缩水。

---

## 一、结论先行

本稿在研究过程中使用了生成式 AI（豆包／Doubao）。AI 参与的环节是：文字起草与改写、中英互译、文献检索与定位、数值复算脚本的编写与执行、Lean 4 形式化账本的编写与调试、排版与 PDF 生成。

AI 不是作者，不署名，不承担任何责任。全部定理陈述、判据设计、论证取舍、结论与撤回决定由作者作出并负责。凡本稿有错，责任在作者，不在工具。

---

## 二、逐环节分工

| 环节 | AI 的角色 | 作者的角色 | 可核验方式 |
|---|---|---|---|
| 研究纲领与核心概念（双域核 {2,3}、算子准入、rad 税、税单 Θ、资格筛、落点 (c)） | 在被给定后做表述整理，不提出纲领 | 提出、裁定、承担 | 概念在正文 §2、§8 的定义处逐条落地 |
| 定理陈述与其取舍 | 无 | 全部由作者给出 | 结论节四档表与"判定落点"节 |
| 论证路线（链唯一性、3-adic 深度锁定与周期 39366、j 展开、容量–需求交点） | 参与推演与计算核对，提出表述形式 | 判断是否成立、是否保留 | 每条后附可复算表达式 |
| 自我推翻的记录（M 型命题被 (1, 2^4374−1, 2^4374) 否证） | 参与 M 值核算与文字整理 | 作出撤回决定 | §1"两种口径之间的逻辑距离"保留原判断与撤回 |
| 数值（q₀、δ、ln c×、k×、β、赋税表） | 编写并运行复算脚本，做逐位比对 | 核对、定稿 | 脚本与逐位复算见 §1、§8；q₀ 六位夹逼不引实数 |
| 文献与存档定位 | 检索、候选筛选 | 确认引用与 DOI | 引用节只列 Zenodo DOI，可逐条点开 |
| 中英文两稿 | 起草、互译、统一术语 | 定稿 | 两稿同源；表述有出入时以作者确认为准 |
| Lean 4 形式化账本 | 协助编写与调试 | 决定哪些进账本、哪些只作备注 | 见第三节；源码随稿 |
| 排版与 PDF | 生成 Markdown 与 PDF | 校对 | 文件随稿 |

---

## 三、形式化部分的特殊说明

工具链为 Lean 4.38.0-rc2、Lake 5.0.0、mathlib master，lake build 2151 jobs 通过、0 error。

- 主账本 `AbcCore.lean`：110 theorem、37 def、11 example，**0 sorry、0 裸 axiom**，只 import Lean 内核，不接 Mathlib。
- 税引理层 `AbcTax.lean`：25 theorem、2 def，**0 sorry、0 裸 axiom**，import 四个 Mathlib 基础模块加 `AbcCore`。
- 信任基分两档，正文一律写明、不互相冒充：**内核档** 为 propext、Classical.choice、Quot.sound；**机检档** 为 native_decide 的见证常量，属编译器求值，不是内核推导。

代码由 AI 协助写成，但每条定理通过与否不由 AI 宣布，由 Lean 内核与编译器判定；同一份源码在同类环境可重编复核。**账本之外仍有两样不在机器里**：sup 相等的归约步（由链唯一性承担）与落点 (c) 本身（就是那条不等式），二者在正文写明，不冒充机检定理。V9 起多出第三样：分类判据组不写成定理，账本里也不设对应条目。

---

## 四、AI 未做、也不承担的事

1. 未生成参考文献：引用节每一条都指向作者已存档的实体，可点开核对。
2. 未替代同行评审：本稿未经同行评审，AI 的参与不构成任何评审或背书。
3. 不承担正确性、原创性与发表伦理责任：原创性主张与优先权主张由作者本人作出并自负。
4. 未用于规避任何平台政策：本声明按 OSF／COS 与主流期刊的披露要求编写，如实列明参与范围。

---

## 五、可核验与复现

**数值**。q₀ 可由 2、3 显式写出——5 = 2+3，23 = 2²(2+3)+3，109 = [(2²(2+3)+3)⁵ − 2] / 3¹⁰，代入即得 q₀ = 1.6299116841270482；δ = 1 − 1/q₀ = 0.3864698255；ln c× = 19.058、k× = 6.08 由 C = 18.246 与 D(k) = 0.62991 ln c + 6.241 相交得出。以上均可脱离本文独立复算。

**形式化**。`abc-lean-source-V10.zip` 随稿提供，含源码与编译状态说明。

**粒度**。如需逐节 AI 参与范围的更细记录，可向作者索取。

---

## 六、一句话版（供元数据或摘要脚注使用）

**中文**：本稿在文献检索、数值复算、Lean 形式化与文字整理环节使用了豆包（Doubao）辅助；研究纲领、定理陈述与结论由作者负责，AI 非作者、不担责。

**English**: Generative AI (Doubao) was used for literature lookup, numerical re-computation, Lean 4 formalization support, translation and copy-editing. The research programme, the theorem statements and the conclusions are the author's alone; AI is not an author and bears no responsibility.

---

---

# AI-Use Disclosure

**Manuscript**: Two-Domain Cores, Operators, and the Maximum-Quality Criterion for abc: A Window-Closing Criterion Isomorphic to the open Paper  
**Version**: V10　**Date**: 2026-12-24　**Author**: sagaistrue  
**Accompanying files**: English manuscript (PDF / Markdown), Chinese manuscript (PDF / Markdown), Lean source package `abc-lean-source-V10.zip`  

**Note on V10**. This version adds one section, narrows one registration and syncs one ledger; no numerical conclusion moves. A new section, "Where the golden chain puts each point", records that the continued fractions of the four recorded points land verbatim on the golden chain 1/1, 2/1, 3/2, 5/3 for four orders; at the fifth order they fork, and q₀ falls in (13/8, 5/3), the only segment of the chain that carries no convergent — the vertex is not a link of the chain but a single skipped step of it. The cost of a skipped step is booked as stock: the denominator leaves the addition chain and brings in 3³=27 (or the even core's deep power 2¹⁰), rad is raised one notch and never comes back down, and each step is charged q₀ ln r with no refund term. Hence Assertion D (machine-checkable: piecewise landing of the four points, no chain point inside a segment, ω reversed), a fifth entry H5 in the criterion group (chain position, a personal-experience classification criterion, not a theorem), and the open leg R narrowed from "the mixed-power case is undecided over the whole domain" to one named pending formula R′ (stock monotonicity of the skip tax), with the global exclusion of mixed-power skeletons recorded as its direct corollary and no longer listed separately. The ledger is synced: ten new §18 entries (100 → 110 theorems, 34 → 37 defs), with ω now counted on rad; the classification criteria are still not written as theorems and the ledger carries no entries for them. The scope of AI involvement, the item-by-item division of labour and the allocation of responsibility are exactly as in V9, and no clause of this statement is changed on that account.

**Note on V9 (historical)**. This version narrows the claim under review as requested at hexagon:2612.06241v1: what is proved is the criterion, not abc itself, and global optimality is registered as an open leg. The scope of AI involvement, the item-by-item division of labour and the allocation of responsibility are exactly as in V8, and no clause of this statement is changed on that account; only the accompanying identifiers (title, version, date, source-package name) and the ledger count are updated (92 → 100 theorems, the eight new ones being integer-inequality machine checks and their readings for the second and third quality groups). The new Assertion Section separates the provable from the personal-experience classification criteria and from the open legs, and the formal statement of that separation is plain: only the first layer is machine-checkable, and the other two are expressly not theorems.

This statement is the full form of the single note carried at the end of the manuscript ("part of the content was generated by Doubao AI"). It is written for the OSF preprint and for any later submission. Where a target journal provides its own template, the journal's template governs; the content below is not reduced.

## 1. Summary

Generative AI (Doubao) was used in the production of this manuscript. Its role was: drafting and rewriting prose, Chinese–English translation, literature lookup and locating, writing and running numerical re-computation scripts, writing and debugging the Lean 4 formal ledger, and typesetting / PDF generation.

AI is not an author. It is not credited, and it bears no responsibility. Every theorem statement, every criterion, every choice of argument, every conclusion and every retraction is the author's, and the author is answerable for them. Any error in this manuscript is the author's, not the tool's.

## 2. Division of labour, item by item

| Item | Role of AI | Role of the author | How it can be checked |
|---|---|---|---|
| Research programme and core concepts (two-domain core {2,3}, operator admission, rad tax, tax ledger Θ, qualification screen, landing point (c)) | Organised the wording once given; proposed no programme | Proposed, adjudicated, answerable | Concepts are defined at §2 and §8 |
| Theorem statements and their selection | None | All of them | Four-grade table in the Conclusion; the landing-point section |
| Lines of argument (chain uniqueness, 3-adic depth locking and period 39366, j-expansion, capacity–demand intersection) | Took part in derivation and arithmetic checks; proposed phrasings | Decided what holds and what stays | Each is followed by an expression that can be recomputed |
| Record of self-refutation (M-type proposition refuted by (1, 2^4374−1, 2^4374)) | Helped compute M and tidy the text | Made the retraction | §1 "The Logical Distance between the Two Formulations" keeps both the original claim and the retraction |
| Numbers (q₀, δ, ln c×, k×, β, tax tables) | Wrote and ran the recomputation scripts; digit-by-digit comparison | Checked and finalised | §1 and §8; the six-digit bracket for q₀ uses no reals |
| Literature and archive locating | Search and candidate screening | Confirmed references and DOIs | The reference section lists Zenodo DOIs only, each clickable |
| Chinese and English versions | Drafting, translation, terminology alignment | Final wording | The two are of one source; where they differ, the author's confirmation governs |
| Lean 4 formal ledger | Assisted in writing and debugging | Decided what enters the ledger and what stays a remark | See §3; source ships with the manuscript |
| Typesetting and PDF | Produced Markdown and PDF | Proofread | Files ship with the manuscript |

## 3. Note on the formal part

Toolchain: Lean 4.38.0-rc2, Lake 5.0.0, mathlib master; lake build completed 2151 jobs with 0 errors.

- Main ledger `AbcCore.lean`: 110 theorems, 37 defs, 11 examples, **0 sorry, 0 bare axioms**, importing only the Lean kernel, not Mathlib.
- Tax-lemma layer `AbcTax.lean`: 25 theorems, 2 defs, **0 sorry, 0 bare axioms**, importing four basic Mathlib modules plus `AbcCore`.
- The trust base is graded in two tiers and the manuscript never lets one impersonate the other: the **kernel tier** is propext, Classical.choice, Quot.sound; the **machine-checked tier** consists of native_decide witness constants, which are compiler evaluations and not kernel derivations.

The code was written with AI assistance, but whether a theorem passes is not announced by AI: it is decided by the Lean kernel and compiler, and the same source recompiles in a comparable environment. **Two things remain outside the ledger** and are stated as such: the reduction step sup over the global domain = sup over k of q(23^k − 2) (carried by chain uniqueness) and the landing point (c) itself (that inequality). Neither is presented as a machine-checked theorem. From V9 there is a third: Criterion Group H is not written as theorems, and the ledger carries no entries for it.

## 4. What AI did not do, and does not carry

1. It generated no references: every item in the reference section points to an archive the author controls, and can be opened and checked.
2. It does not substitute for peer review: this manuscript has not been peer reviewed, and AI involvement is no review and no endorsement.
3. It bears no responsibility for correctness, originality or publication ethics. Claims of originality and of priority are the author's, and the author's alone.
4. It was not used to evade any platform policy. This statement follows OSF/COS and general journal disclosure requirements and states the scope of involvement as it stands.

## 5. Verification and reproduction

**Numbers**. q₀ can be written explicitly from 2 and 3 alone — 5 = 2+3, 23 = 2²(2+3)+3, 109 = [(2²(2+3)+3)⁵ − 2] / 3¹⁰ — giving q₀ = 1.6299116841270482; δ = 1 − 1/q₀ = 0.3864698255; ln c× = 19.058 and k× = 6.08 from intersecting C = 18.246 with D(k) = 0.62991 ln c + 6.241. All of these can be recomputed independently of this paper.

**Formalization**. `abc-lean-source-V10.zip` ships with the manuscript, with the source and the build status.

**Granularity**. A section-by-section record of AI involvement is available from the author on request.

## 6. One-sentence version (for metadata or an abstract footnote)

**English**: Generative AI (Doubao) was used for literature lookup, numerical re-computation, Lean 4 formalization support, translation and copy-editing. The research programme, the theorem statements and the conclusions are the author's alone; AI is not an author and bears no responsibility.

**中文**：本稿在文献检索、数值复算、Lean 形式化与文字整理环节使用了豆包（Doubao）辅助；研究纲领、定理陈述与结论由作者负责，AI 非作者、不担责。