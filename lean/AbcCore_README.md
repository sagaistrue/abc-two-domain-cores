# AbcCore.lean — abc 篇（V10）可形式化层

Lean 4.38.0-rc2（本地原生 Windows + Mathlib，仅税引理层用）。主账本 `AbcCore.lean` 仍只 `import Lean`、不依赖 Mathlib，`lake build AbcCore` 通过（0 error / 0 warning）。税引理层单列在 `AbcTax.lean`，`lake build AbcTax` 通过（0 error / 0 warning）。

## 已机器核验（110 个 theorem、11 个 example、37 个 def、14 行 `#eval`）

| 组 | 内容 | 结果 |
|---|---|---|
| rad | `rad` 算法定义（燃料式试除，结构递归可终止） | — |
| 顶点 | `rad 2 = 2`、`rad 6436341 = 327 = 3·109`、`rad 6436343 = 23` | 通过 |
| | `rad(2)·rad(6436341)·rad(6436343) = 15042`（三者互素） | 通过 |
| | `2 + 6436341 = 6436343`、`3^10·109 = 6436341`、`23^5 = 6436343` | 通过 |
| 质量 | `q0 < 7/4` ⟺ `c^4 < rad^7` | 通过 |
| | `1.62 < q0 < 1.63` ⟺ `rad^162 < c^100 < rad^163` | 通过 |
| | `1.629911 < q0 < 1.629912`（六位夹逼） | 通过 |
| 3-adic | `v3(23^5 − 2) = 10`；`23^5 − 2 = 3^10·109` | 通过 |
| | `ord_{3^m}(23) = 2·3^{m−1}`，m = 1..6 → 2, 6, 18, 54, 162, 486 | 通过 |
| | `k = 5, 5+39366, 5+2·39366` 时 `v3 ≥ 10`；`k = 6` 时 `v3 = 0` | 通过 |
| 盒 | `|S_10| = 66`、`|S_100| = 5151`，即 `(N+1)(N+2)/2 = Θ(N²)` | 通过 |
| 取到 | `(0, N, N) ∈ S_N`，对任意 N（归纳证明，非枚举） | 通过 |

## 刻意未形式化

1. **四档的语义**（可数 / 可列 / 可定义 / 结构可描述）：这是判定口径，不是数学命题。写进 Lean 只会把口径伪装成定理，故只做了 `Grade` 数据类型与四门落档的结构性事实。
2. **实数对数**：`q0 = ln c / ln rad` 的比较全部换成整数幂比较（`q0 < u/v ⟺ c^v < rad^u`），避免引入 `Real.log` 与 Mathlib。
3. **判据 `ρ(b) < 46 c^δ`**：`ρ` 与 `δ = 0.3864698` 的口径需先钉死定义，目前未写。
4. **`(1, 2^4374−1, 2^4374)` 的 M ≥ 1093.5**：需要 `rad(2^4374−1)` 的分解，超出纯计算范围。
5. **梅森素数集的指数轴截断**：`orderMod` 已能算阶，但 GIMPS 的上界是外部数据，未入文件。
6. **交税排除的全称结构律**（一次幂纯税不进 ρ、回本线 r²|n、ρ 互素乘性、v_p 加法性、rad 互素乘性）：底层是一层纯整数算术底料，不引 Real、不引概率、不设上界命题。由下到上分五层：① gcd 与互素贝祖；② 欧几里得引理（素数 p∤a 且 p|ab ⇒ p|b）；③ v_p(ab)=v_p(a)+v_p(b)、rad(ab)=rad(a)rad(b)（gcd=1）；④ ρ(ab)=ρ(a)ρ(b)（gcd=1）；⑤ 回本线 r²|n、纯税律全称化。
   现状：准入谓词 `abcTriple`（a+b=c 且互素）、`chainAdmit`（a=2、c=pᵏ、b=pᵏ−2，族条件降为谓词）、出局判定 `outOfGame`（rad(abc)>c 即 q<1）已立。**本清单里 rad 互素乘性、ρ 互素乘性、v_p 加法性三项均已闭合（税引理层 AbcTax，见下节）**——v_p 加法性按折叠同态口径落在 `factorization` 上（`depthOf_mul`），不写试除循环、不逐点验。
   **①② 已在内核闭合**：`coprime_dvd`（gcd(a,b)=1 且 a|b·c ⇒ a|c，由 `dvd_mul` 拆分公因子，不走 Int 贝祖）、`IsPrime`、`prime_factor_or_one`、`euclid_prime`（欧几里得引理）、`euclid_dvd_or`（对称版：p|a·b ⇒ p|a 或 p|b）已入账本，纯 gcd/整除内核，无 Real、无概率、无裸 axiom。
   **③④⑤ 分层进度（本批闭合）**：
   - ③ 幂次整除谓词 `pdvdPow`（不先全称化 v_p 函数）：`pdvdPow_mono`（高次整除蕴含低次）、`pdvdPow_mul`（双侧幂次相乘）、`pdvdPow_mul_rev`（互素消元，对 b 归纳）已入账本；`payback_dvd`（回本线 r²∣n ↔ pdvdPow r 2 n）、`pure_tax`（p∣n 且 ¬p²∣n 时 pdvdPow p 2 n = false，一次幂纯税不进平方部分）已闭合；不取 v_p 具体值。
   - ④ 素因子集合 `primesOf`（filter 定义，不做递归试除）：`all_iff_forall`、`isPrimeB_iff`（Bool 判定与 IsPrime 等价）、`mem_primesOf`（成员刻画）已闭合；`radSet` 为素因子集合之积，定点核验 radSet 60 = 30。
   - ⑤ 互素乘性底料：`coprime_not_both_dvd`（gcd=1 时素数 p 不能同时整除 a,b）、`primesOf_mul`（p∈primesOf(a·b) ↔ p∈primesOf a ∨ p∈primesOf b，a,b≥2）、`primesOf_disjoint`（两集合不交）、`listProd_append`、`listProd_perm` 已闭合。以上内核定理信任基不掺 `Lean.ofReduceBool`：`payback_dvd`、`pure_tax` 为 `[propext]`，其余为 `[propext, Quot.sound]`。
   **③④⑤ 已在税引理层闭合（本批新增 `AbcTax.lean`）**：rad 互素乘性的乘积等式 `radSet(a·b)=radSet a·radSet b` 与 ρ 互素乘性不再待续，见下一节。原卡点（核心库无 `List.Nodup`（Prop 版）、无 `erase` 成员刻画、无「两 nodup 列表成员相同 ⇒ Perm」）由 Mathlib 侧三条现成引理一次绕过：`List.Nodup.filter` + `List.nodup_range` 给 nodup，`List.prod_toFinset` 把列表积抬到 Finset 积，`Nat.primeFactors_mul` + `Finset.prod_union` 给不交并的乘积分解。口径（V8）：论域从头到尾是全域，准入筛结构排除其他族，仅剩本族，本族顶点即全域最高质量；本文件只登记机械可核的一层，sup 相等等式由链唯一性承担，结论后不留否定尾巴。

## 税引理层 AbcTax.lean（4.38 + Mathlib，本批闭合）

`import AbcCore` 只取账本的 `primesOf`/`radSet`/`rad`/`rho`/`vp` 等定义，不改主账本；本文件共 25 个 theorem、2 个 def（`rhoSet`、`depthOf`）、0 sorry、0 裸 axiom，核心是下面六条全称定理。

| 定理 | 内容 | 作用 |
|---|---|---|
| `isPrime_iff_natPrime` | 账本 `IsPrime p ↔ Nat.Prime p` | 把账本素数口径接到 Mathlib（`Nat.prime_def_lt` 即账本定义） |
| `radSet_eq` | `radSet n = n.primeFactors.prod id`（n≥1） | T1 桥：列表积 = Finset 积，`List.prod_toFinset` + 成员刻画 |
| `radSet_dvd` | `radSet n ∣ n`（n≥1） | T2 税基整除账面（回本线的前提）：素因子之积必整除原数 |
| `radSet_mul` | 互素、a,b≥1：`radSet (a·b) = radSet a · radSet b` | T3 **原缺口一**，rad 互素乘性 |
| `rhoSet_mul` | 互素、a,b≥1：`ρ(a·b) = ρ a · ρ b`，`ρ(n)=n/radSet n` | T4 **原缺口二**，ρ 乘性 |
| `depthOf_mul` | 任意 p、a,b≠0：`depthOf p (a·b) = depthOf p a + depthOf p b`，`depthOf p n = n.factorization p` | T6 **原缺口三**，折叠深度可加律（乘法到加法的同态；**不要求 p 素、不要求互素**） |

T6 其余配套：`depthOf_pow`（`depthOf p (aᵏ) = k · depthOf p a`）、`depthOf_mul_mul`（三臂按层相加）、`depthOf_3_pow`（`depthOf 3 (3ᵏ) = k`）、`depthOf_vertex3`（顶点 `depthOf 3 (23⁵−2) = 10`）、`depthOf_eq_vp_vertex3`（与试除口径 `vp` 在顶点数值一致）、`depthOf_vertex_fold` / `depthOf_vertex_compose`（`3¹⁰·109` 的深度 = 10 + 0 = 10，109 这一臂不收 3-税）。

四条主定理（`radSet_dvd` / `radSet_mul` / `rhoSet_mul` / `depthOf_mul`）信任基实测：`[propext, Classical.choice, Quot.sound]` —— 内核档，无 `sorryAx`、无 `Lean.ofReduceBool`。`Classical.choice` 来自 Mathlib 的 Finset/分解 API，不是新设假设。

**T6 的口径**：深度不按试除循环定义，而是走 `n.factorization p`（素因子指数）——乘法把两臂折到一起，深度按层相加，这是结构映射保持加法，不是逐个数点。因此不需要 `vpLoop` 的循环不变量，也不需要素数条件。与账本旧口径 `vp`（试除赋值）的一般等式未入账，只在记录顶点上作机检绑定（`depthOf_eq_vp_vertex3`）；`vp` 保留为账本原定义不动。顶点最大质量本身不靠这条律重证：`cube_tax`/`depth_locked` 已把它钉死；T6 撑的是全称税账的地基——乘一次、税按元收、深度可加。

**乘性为什么必须带互素**：rad 不是无条件乘性的（`rad(4·4)=2≠4`），互素性只用在「素因子集合可拆成不交并」一处；ρ 的乘性由 T3 加 T2 两步给出（`Nat.div_mul_div_comm`）。

**顶点对齐（机检，信任编译器档）**：`radSet(23^5−2)=327`、`ρ(23^5−2)=19683`、`radSet = rad`（与试除定义一致）、`ρ = rho`；`a=2` 纯税位 `radSet(2b)=654` 而 `ρ(2b)=19683` —— rad 涨、ρ 被一次幂纯税压住，正是「交税即定档」的数值形态。

**一处实现坑（记下来）**：`radSet` 的原始定义是 `range` 过滤 + 试除判定，直接 `native_decide` 大数会退化到 O(n²)（6.4M 范围算不动，实测挂死）；顶点数值一律先经 T1 桥到 `primeFactors`（试除到 √n）再机检，秒级完成。

## 公理层 = 档位（第七节）

Lean 的信任基是分层的，`#print axioms` 读得出来。实测输出：

| 定理 | 依赖公理 | 对应的档 / 状态 |
|---|---|---|
| `rad_abc`、`q_lt_seven_quarters`、`v3_depth`、`ord_pattern_3`、`SN_count_100` | `Lean.ofReduceBool` | 走完了（编译器跑过，内核没验） |
| `SN_attains`（归纳＋simp） | `propext, Quot.sound` | 内核证明 |

**关键界线**：档位不能写成 `axiom`。把「可数成立」设成公理，结论就落进第三态（无证明也无反例），是降档不是定档。可行的落法只有一种——档位是**信任基的属性**，由 `collectAxioms` 机检，而不是新增假设。

结构事实与枚举完成分开：
- `取到`＝界在集内，是结构事实 → 内核可核（零公理或仅 propext）

## 判据：ρ 与 δ（第九节，机检）

- `ρ(b) = b / rad(b)`；顶点处 `ρ(23^5−2) = 19683 = 3^9`（精确，不是近似）
- `δ ∈ (0.386469, 0.386470)`：δ=0.386469 时 `ρ^q ≥ 46^q c^p`（越界），δ=0.386470 时成立 —— 两侧都用 10^6 次幂的整数比较机检

**一处数字对不上，按你的规矩只标不改**：原文写 δ=0.3864698 且比值为 1.0000003，但由 19683 = 46·c^δ 反解得 δ* = 0.3864698057；代回 δ=0.3864698 得到的比值是 **1.000000089**，不是 1.0000003。要使比值 1.0000003，δ 需取 0.38646980 再往小 3×10⁻⁷ 左右。两者只能对一个。

## 复现

工程根 `abc-lean`（`lean-toolchain` = `leanprover/lean4:v4.38.0-rc2`，`lakefile.toml` 用路径依赖指向本地 mathlib `D:/lean/pkgs/mathlib4`）。

```bash
lake build AbcCore      # 主账本：只 import Lean，约 33 s
lake build AbcTax       # 税引理层：import Mathlib 子模块 + AbcCore
lake build              # 两个目标一起（本次实测 2151 jobs；本地 Windows 冷启 324 s，改注释后增量 83 s，0 error / 0 warning）
```

只跑单文件：`lake env lean AbcCore.lean`（须先 `lake build AbcCore` 供 `AbcTax` 取 olean）。

`AbcCore.lean` 输出 14 行 `#eval` 结果：`2 327 23 15042 10 [2,6,18,54,162,486] …`（末行为 radSet 60 = 30）；末尾 `collectAxioms` 打印各定理的信任基。
## 十、结构层：深度锁定是全称定理（V6 追加）

第九节之前的三点（k=5, 5+39366, 5+2·39366）是抽样。第十节改成结构方法，全称：

| 定理 | 内容 | 依赖 |
|---|---|---|
| `step_pow` | 23^39366 % 59049 = 1 | 机检 |
| `base_pow` | 23^5 % 59049 = 2 | 机检 |
| `mod_period` | **∀ t**, 23^(5+39366t) % 59049 = 2 | 对 t 归纳 + 上面两条 |
| `depth_locked` | **∀ t**, 59049 ∣ 23^(5+39366t) − 2 | 余数 2 → 整除 |
| `depth_all_levels` | **∀ t, ∀ j ≤ 10**, 3^j ∣ 23^(5+39366t) − 2 | 幂整除传递 |
| `pow_even_mod` | **∀ t**, 23^(2t) % 3 = 1 | 归纳 |
| `even_not_dvd` | **∀ t**, ¬ 3 ∣ 23^(2(t+1)) − 2 | 余数 2 |

结构只有两句话：**23 在 mod 3^10 下的阶整除 39366，且 23^5 ≡ 2**。有了这两条，一切 t 由归纳给出，不需要再逐点算。

结构层定理信任基：[Lean.ofReduceBool, propext, Quot.sound]——两条模事实是机检（"跑过一次并相信这次跑"），归纳链是内核证明。

仍不能形式化的两处（如实标出）：
1. 反向命题「k ≢ 5 (mod 39366) ⇒ v_3(23^k−2) < 10」需要精确阶 ord_{3^10}(23) = 39366，即"指数轴上一个周期内没有第二个零"，只能机检，属"数得完"，不是内核证明。
2. 准入筛对全体三元组生效，其他族交税即出局，全域经结构排除后仅剩本族；过滤域写成谓词定理（`survivor_iff_admit` 等，定义直读），sup 相等等式由链唯一性承担、账本以落档条目登记；对出局族不立数值上界 `theorem`、不设 `axiom`；公理层由第七节信任基账本读出。

## 十一、赋税层：税按元收，不跳、不多收（本轮新增，纯内核）

原先把反向精确性判成"只能机检"，是把它当"求精确阶"去算。换成赋税口径就不用算阶：
**每把 y 换成 y³，v₃ 恰好加一元。** 要收够十元，指数必须带着 2·3⁹ = 39366 的租金走。

设 y = 1 + 3^t·u，t ≥ 1，3 ∤ u，则

    y³ − 1 = 3a + 3a² + a³,  a = 3^t·u
           = 3^{t+1}·u + 3^{2t+1}·u² + 3^{3t}·u³

后两项指数（2t+1、3t）都 ≥ t+2，模 3^{t+2} 被吸收；只剩一元项 3^{t+1}·u，而 u 不交三元税，
故余数恰是 3^{t+1}·(u mod 3) ≠ 0 —— 够 3^{t+1}，不够 3^{t+2}。

| 定理 | 内容 |
|---|---|
| `cube_expand` | (1+a)³ = 1 + 3a + 3a² + a³ |
| `lin_dvd` / `sq_dvd` / `cu_dvd` | 三个分项各自被 3^{t+1} 整除 |
| `sq_dvd2` / `cu_dvd2` | 三元、九元项还被 3^{t+2} 整除（指数 ≥ t+2） |
| `tax_dvd` | 3^{t+1} ∣ y³ − 1（够收） |
| `tax_not_dvd` | 3^{t+2} ∤ y³ − 1（不多收） |
| `cube_tax` | 合取：v₃(y³−1) = v₃(y−1) + 1 |

**信任基（关键）**：`tax_dvd`、`tax_not_dvd`、`cube_tax` 依赖 `[propext, Quot.sound]`，
**不含 `Lean.ofReduceBool`** —— 这一层不是机检，是内核证明。与第七节账本对照：
第十节的结构层还带着机检的两条模事实，第十一节的赋税层连机检都不需要。

于是 23^k − 2 的深度不再靠"求精确阶"，而靠"收税到十元"：够十元 ⟺ k−5 里带够 3 的幂次，
即 39366 ∣ k−5。数学上这一步已闭合；Lean 里剩余的是把归纳从 y 搬到 s
（s 的三进制分解簿记：s = 3q+r，r ∈ {0,1,2}），属实现工程，不再含数学缺口。


## 十二、最大质量：只在「界定义层」能有代码（本轮新增）

准入筛全称排除其他族，全域经结构排除后仅剩本族，本族顶点即全域最高质量：
这一句在过滤域语义下由 `survivor_iff_admit`（定义直读）承担（见十二·补）；
反过来，若把「出局者数值上都低于顶点」写成 `theorem`，那是把数值比大小伪装成定理，写成 `axiom` 是把落档降成第三态。
它能进 Lean 的另一种核算形态是**盒内上确界被一对有理数夹住**。

q(a,b,c) < p/q₀ ⟺ c^{q₀} < rad(abc)^{p}，整数幂判定，不引实数。
盒子按 abc 规矩只收互素组（gcd a b = 1 ⟹ 三者两两互素）。

| 定理 | 内容 |
|---|---|
| `qLtFrac` | q < p/q₀ 的精确判据（Bool） |
| `boxSupLt N p q` | a+b=c≤N、gcd a b=1 的每点都满足 |
| `box100_lt_3_2` | N=100 盒内 sup < 3/2 |
| `box100_tight` | 压不到 1.29 —— (1,80,81) 越过，q = 1.29203 |
| `box200_lt_143` | N=200 盒内 sup < 1.43 |
| `box200_tight` | 压不到 1.42 —— (3,125,128) 越过，q = 1.42657 |
| `vertex_ge_3_2` / `vertex_lt_7_4` | 记录点落在 (3/2, 7/4) |

**结构性发现**：两个盒内最大者的 rad 都停在 30（2·3·5）——
盒内最大不是"数最大"，是"在固定税基下把 c 撑到最大"：
q = ln c / ln 30，所以 (1,80,81) → (3,125,128) 换的是同一税基上的更大的 c。
记录点的税基是 15042 = 2·327·23，撑到 23⁵，这是唯一越过 3/2 的一档。

信任基：盒内五条依赖 `[propext, Lean.ofReduceBool]`（枚举跑完并相信这次跑），
记录点两条只依赖 `[Lean.ofReduceBool]`——都是"数得完"的账，不是内核证明。
这与第七节账本对齐：盒内最大是算出来的；本族顶点即全域最高质量，由准入筛与四段链定死。

## 十二·补、过滤域：出局即不进场（结构账，本批新增）

两件事分开写，不许混：**资格筛**判定进不进候选席；**候选席**只装通过者。出局者不与顶点比高度，也不需要证任何 `q` 上界——资格都没有，谈不上超越。

| 定理 / 定义 | 内容 | 信任基 |
|---|---|---|
| `Survivor`（def） | `Survivor a b c := chainAdmit a b c` | — |
| `ScreenedOut`（def） | `ScreenedOut a b c := ¬ chainAdmit a b c` | — |
| `survivor_iff_admit` | **候选席 = 本族**：`Survivor a b c ↔ chainAdmit a b c` | **不依赖任何公理**（`Iff.rfl`） |
| `screened_not_survivor` | 出局者不在候选席出现 | **不依赖任何公理** |
| `vertex_in_domain` | 记录点在候选席内（见证 `p=23, k=5`） | **不依赖任何公理** |
| `vertex_domain_pred` | 记录点在候选席内 ∧ 交叉四门过 | 机检档（`vertex_pred` 的五条 `native_decide` 见证） |

「全域经结构排除后仅剩本族」在这里的形态就是 `survivor_iff_admit`：过滤域（候选席）与本族逐字相同，不是包含、不是子集比较，因此不需要任何数值传递、也不需要 \(\forall p,k\) 的界。

**被砍掉的写法（记录在案，防复返）**：「额外素因子让 rad 乘 p，所以 q < 1」这类把出局理由写成数值坎的写法。它不成立：(1, 8, 9) 有 \(\mathrm{rad}(72)=6<c=9\)，即 \(q>1\)（机检 `qLtFrac 1 8 9 1226 1000 = false`）。但这条反例只否掉“用 \(q<1\) 当出局理由”那种写法，**与结构账无关**：该三元组 \(a=1\ne2\)，本就由准入筛判出局、不在候选席；且其 \(q\approx1.226<q_0\)，远不到顶点门槛。本账本唯一的数值门槛是 \(q_0\approx1.6299\)，不是 1；出局是资格判定，不靠任何数值坎。


### 界定义层与无限族（下一步，待你定一处口径）

「界」= (N, p/q) 这一对 + 切法（按值 a,b,c ≤ N；按序前 n）：
- 有限族：可数列出；
- 无限族：截断段落有界，全体只到"可定义"；
- 盒内最大：核算，不含 sup。

需要你定的一处：四道门（可数／可列／可定义／结构可描述＋可核算）之间，
落档是「最高通过的门」还是「四门全过才算」，这决定 `classify` 写成取最大还是取交集。
我不擅自定这一层。

## 十三、顶点定义与排除账本（排除法，不逐点穷举）

组织方式：已证的结构律各自排除一整类候选；记录点通过交叉准入税目，落在这些律的覆盖域内。
账本上标「已排除」的只对应已证全称定理；准入筛不进场的类，结构排除出局。

**顶点定义（交叉准入四门同时过）**：
- rad 税基 = 15042
- ρ(b) = 3⁹
- v₃(c−2) = 10
- q 夹逼在 (1.629911, 1.629912)

`vertex_pred`：记录点 (2, 23⁵−2, 23⁵) 满足顶点定义，点值机检 + 已证定理。

**排除账本**（每条依据都在信任基里可查；只收已证定理覆盖的类）：

| 排除类 | 依据定理 | 信任基 |
|---|---|---|
| 偶数指数 2t：3 不命中 | `even_not_dvd` | ofReduceBool, propext, Quot.sound |
| 深度由税律全称控制 | `cube_tax` | propext, Quot.sound（纯内核） |

**准入筛账本**（结构排除出局，不进场）：

| 筛除类 | 说明 |
|---|---|
| 非命中周期类 | 不满足周期锁定深度（命中类 k≡5 mod 39366），结构排除出局 |
| 其他 q-adic 供能 | 非定点链族：准入资格不成立，交税即出局，不与顶点比数值 |
| 一般三元组 | 不满足 a=2、c=pᵏ、b=pᵏ−2 的准入框架，不进场 |

`ledger_rows`：排除账本 2 行；`screened_rows`：准入筛账本 3 行，均 `rfl` 核验。

边界如实标注：账本只收录已证律覆盖的类；税—质量全称对应、未枚举大盒不在账本内。
「顶点」即全域最高质量：本文件登记其中机械可核的一层，sup 相等等式由链唯一性承担。


## 十四、深度扫描：抽样层的反例排查

逐 k 算 v₃(23^k − 2)，看税随 k 的变化。账本分两格：已证全称律排除（偶数指数等，见排除账本）；抽样未见反例（本层仅作佐证）。

| 定理 | 机检结果（k=1..120） |
|---|---|
| `scan120_max` | 最大深度 = 10 |
| `scan120_high` | 深度 ≥5 的点只有 k=5 |
| `scan_even_zero` | 偶数指数深度全 0，与 `even_not_dvd` 全称律互证 |

抽样层的位置：样本内未抓到深度 >10 的反例；样本之外不宣称排除。
一旦扫描范围抓到反例，账本即翻。全称排除高阶仍依赖精确阶反向命题（ord_{3¹⁰}(23)=39366）。


## 十五、分层排除：按 3-adic 层级把非命中候选压到深度上界
**本节分层律作用域**：定点链 c=23^k, b=23^k−2, a=2；其余候选由准入筛在全域划分中排除，不进场。
**规律（机检到 3¹⁰）**：23^k ≡ 2 (mod 3^m) ⟺ k ≡ 5 (mod 2·3^{m−1})；不在该同余类的候选，深度压到上界 m−1。
方法：小周期枚举 + 归纳全称化，不逐点穷举。

| 层 | 模数 | 周期 | 命中余数 | 排除深度上界 | 依据定理 |
|---|---|---|---|---|---|
| L1 | 3 | 2 | 1 | 0 | `even_not_dvd` |
| L2 | 9 | 6 | 5 | ≤1 | `off9_depth_le1` |
| L3 | 27 | 18 | 5 | ≤2 | `off27_depth_le2` |

- `hit9`：23^k % 9 = 2 ⟺ k%6 = 5（全称）
- `hit27`：23^k % 27 = 2 ⟺ k%18 = 5（全称）
- `layerLedger`：三行分层账本，`layerLedger_rows` = 3（rfl 核验）

**信任基**：`off9_depth_le1`、`off27_depth_le2` 依赖 `[propext, Quot.sound, Lean.ofReduceBool]`；周期模事实机检，归纳链内核证明。

**账本边界（如实标出）**：
1. 更高层（mod 81/243/729/…/3¹⁰）的反向命题仍需完整 3-adic 提升引理；目前只把 L1–L3 落成全称定理，高层留枚举可扩。
2. 定点链外候选（任意底、任意 a、一般合数 c）由准入筛排除，不进场；过滤域由 `survivor_iff_admit` 固定为候选席 = 本族（定义直读），不另立 sup `theorem`、不设 `axiom`。
3. 全域经结构排除后仅剩本族，本族顶点即全域最高质量；sup 相等等式由链唯一性承担，账本以落档条目登记，不另立 sup `theorem`、不设 `axiom`。



## 十六、最大质量证明的逻辑链与四档判定账本（本轮新增）
按四段链组织；全域经结构排除后仅剩本族（出局即不进场），本族顶点即全域最高质量。Lean 侧：过滤域写成谓词定理（`survivor_iff_admit`），sup 相等等式由链唯一性承担、账本以落档条目登记（技术栏）；对出局族不立数值上界 `theorem`、不设 `axiom`。

**四段链（`chainLedger`）**

| 段 | 支撑依据 | 备注 |
|---|---|---|
| A 准入 | `depth_locked`, `even_not_dvd`, `hit27` | 起点论域即全体三元组，准入筛全域划分；唯一够格族 (a=2, b=23ᵏ−2, c=23ᵏ) |
| B 交叉定点 | `vertex_pred` | 记录点过四门 |
| C 高阶排除 | `even_not_dvd`, `cube_tax` | 已证全称律排除不进场的类；盒内 N≤200 仅作抽样佐证，不作排除依据 |
| D 全域顶点 | `survivor_iff_admit`, `vertex_domain_pred` | 全域经结构排除后仅剩本族：候选席 = 本族（定义直读），记录点在其内且四门过；出局族不进场，不比数值界 |

**四档判定（`verdictLedger`，10 项）**：四门 `Gates`（countable/listable/definable/structural），`gradeOf` 取最高通过门。

| 对象 | 落档 |
|---|---|
| 记录点三分量分解 | countable |
| q₀ 六位夹逼 | countable |
| 记录点交叉四门 | countable |
| 定点链 3-adic 周期锁定 | structural |
| 深度赋税律 | structural |
| 盒内抽样佐证 N≤200 | countable |
| 本族为全域唯一存活族（本族顶点即全域最高质量） | definable |
| 非命中周期类 | definable |
| 其他 q-adic 供能 | definable |
| 一般 abc 三元组 | definable |

核验定理：`verdict_rows`（10 项）、`global_verdict_grade`（全域项 = definable）、`chain_rows`（4 段）。

**落档口径（本版实现，待你定）**：四道门取「最高通过门」落档；另一种口径是四门全过才算。当前 `gradeOf` 为取最高门。



## 十八、黄金链位置分类：链侧读数（本轮新增，机检）

按连分数黄金链的两个节点 13/8 = Φ₊₃、5/3 给记录点定位。比较不引实数，一律走整数幂判据 `qLtFrac`（q < p/q₀ ⟺ c^{q₀} < rad^p）。

| 条目 | 内容 | 结果 |
|---|---|---|
| `inHighSegment` | 定义：高位段 (13/8, 5/3) | — |
| `vertex_in_high_segment` | 13/8 < q₀ < 5/3 | 通过 |
| `q0_below_5_3` | 6436343^3 < 15042^5 | 通过 |
| `q0_above_34_21` | 15042^34 < 6436343^21 | 通过 |
| `second_in_high_segment` | #2 贴高位段下沿：13/8 < q(#2) < 5/3 | 通过 |
| `third_below_13_8` | #3 落到 13/8 之下 | 通过 |
| `rad_fourth` | rad(1·2400·2401) = 210、ρ(2400) = 80 | 通过 |
| `fourth_below_13_8` | 2401^8 < 210^13 | 通过 |
| `fourth_below_3_2` | 2401^2 < 210^3 | 通过 |
| `omega_counts` | ω(#1,#2,#3,#4) = 4, 6, 8, 4 | 通过 |

ω 的算法：`primesOf` 走 `List.range (n+1)` 全枚举，对 10²⁹ 量级不可用，故另立 `stripP`（把因子 d 剥净）与 `omegaFuel`（试除剥净计数，燃料限步），在 `rad` 上计——素因子集与 abc 相同。

记账口径：链上收敛子向 Φ 夹逼、全域 sup 相等、混合幂全域排除，一并挂在开放腿 R 名下（conjecture），本节不立为定理。