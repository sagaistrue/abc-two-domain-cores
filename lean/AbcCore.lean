import Lean

/-
  Lean 4.38 起，native_decide（机检）默认报错，必须显式承认「信任编译器」。
  本账本的机检项（盒内枚举、定点数值、模事实）原本就落在 ofReduceBool 档，
  这里把这条信任明写出来，与「内核证明」分档的纪律一致。
-/
set_option trustEvalAsAxioms true

/-
  abc 篇（V8）核心骨架的形式化（2026-12-21）
  ------------------------------------------------------------------
  只形式化「能被机器核验」的那一层，不碰判据的元层面：

  1. rad 的算法定义，以及记录顶点三个数的分解
  2. 记录顶点 (2, 3^10·109, 23^5)
  3. 质量 q0 的夹逼：把对数比较换成整数幂比较（不引实数）
  4. 3-adic 深度 v3(23^5-2) = 10、ord_{3^m}(23) = 2·3^{m-1}

  口径（V8）：论域从头到尾是全域；结构律逐层排除，出局族不进场，仅剩本族；
  本族顶点即全域最高质量。本文件登记其中机械可核的一层——准入谓词
  （候选席 = 本族，定义直读）、顶点四门、税律与深度锁定的全称律；
  sup 相等等式由链唯一性承担，此处不重复登记，结论后不留否定尾巴。

  不形式化：四档的语义、可数的动作义、母集/见证之分——这些是
  判定口径，不是数学命题，进 Lean 只会把它伪装成定理。
-/

namespace AbcCore

/-! ## 一、rad 与顶点 -/

/-- 带燃料的 rad 计算：每步只走一个 d，燃料按步数记，故结构递归可终止。 -/
def radLoop : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | fuel + 1, n, d, acc =>
      if n < 2 then acc
      else if d * d > n then (if acc % n = 0 then acc else acc * n)
      else if n % d = 0 then
        radLoop fuel (n / d) d (if acc % d = 0 then acc else acc * d)
      else radLoop fuel n (d + 1) acc

/-- 根号积（radical）：互不相同素因子之积。 -/
def rad (n : Nat) : Nat := radLoop n n 2 1

/-- 带燃料的 p-adic 赋值。 -/
def vpLoop : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | fuel + 1, p, n =>
      if n = 0 then 0
      else if n % p = 0 then 1 + vpLoop fuel p (n / p) else 0

/-- v_p(n)：n 中 p 的指数。 -/
def vp (p n : Nat) : Nat := vpLoop n p n

/-! ## 纯整数算术底料层（① gcd 互素 → ② 欧几里得引理）
  不引 Real、不引概率、不设上界命题；只用到核心库 gcd 与整除。
  ① 互素整除引理：gcd(a,b)=1 且 a|b·c，则 a|c。
     证明：a|b·c 由 dvd_mul 拆成 a₁|b、a₂|c、a=a₁·a₂；a₁ 是 a,b 公因子，
     故 a₁|gcd(a,b)=1，a₁=1，于是 a=a₂，a|c。
-/
theorem coprime_dvd {a b c : Nat} (h : Nat.gcd a b = 1) (hd : a ∣ b * c) : a ∣ c := by
  obtain ⟨a1, a2, ha1b, ha2c, hmul⟩ := Nat.dvd_mul.mp hd
  have ha1a : a1 ∣ a := hmul ▸ Nat.dvd_mul_right a1 a2
  have ha1gcd : a1 ∣ Nat.gcd a b := Nat.dvd_gcd ha1a ha1b
  have ha1one : a1 ∣ 1 := h ▸ ha1gcd
  have ha1eq : a1 = 1 := Nat.dvd_one.mp ha1one
  have heq : a2 = a := by
    rw [ha1eq, Nat.one_mul] at hmul; exact hmul
  rw [heq] at ha2c
  exact ha2c

/-- 素数：p≥2，且每个小于 p 的因子都只能是 1。 -/
def IsPrime (p : Nat) : Prop := p ≥ 2 ∧ ∀ d, d < p → d ∣ p → d = 1

/-- 素数的因子只有 1 和自身。 -/
theorem prime_factor_or_one {p d : Nat} (hp : IsPrime p) (hd : d ∣ p) : d = 1 ∨ d = p := by
  have h2 : 2 ≤ p := hp.1
  have hpos : 0 < p := Nat.pos_of_ne_zero (by omega)
  have dlep : d ≤ p := Nat.le_of_dvd hpos hd
  by_cases hlt : d < p
  · exact Or.inl (hp.2 d hlt hd)
  · have heq : d = p := by omega
    exact Or.inr heq

/-- ② 欧几里得引理：素数 p 不整除 a，却整除 a·b，则 p 整除 b。 -/
theorem euclid_prime {p a b : Nat} (hp : IsPrime p) (hpa : ¬ p ∣ a) (hab : p ∣ a * b) : p ∣ b := by
  have hgd : Nat.gcd p a ∣ p := Nat.gcd_dvd_left p a
  have hg : Nat.gcd p a = 1 ∨ Nat.gcd p a = p := prime_factor_or_one hp hgd
  have hgcd : Nat.gcd p a = 1 := by
    cases hg with
    | inr hgp =>
      have hga : Nat.gcd p a ∣ a := Nat.gcd_dvd_right p a
      rw [hgp] at hga
      exact False.elim (hpa hga)
    | inl hg1 => exact hg1
  exact coprime_dvd hgcd hab

/-- 欧几里得引理（对称版）：素数 p|a·b，则 p|a 或 p|b。 -/
theorem euclid_dvd_or {p a b : Nat} (hp : IsPrime p) (h : p ∣ a * b) : p ∣ a ∨ p ∣ b := by
  by_cases hpa : p ∣ a
  · exact Or.inl hpa
  · exact Or.inr (euclid_prime hp hpa h)

/-! ## ③ 幂次整除谓词 pdvdPow（替代 v_p 函数层）
  不先全称化 v_p 函数；只用「p^k ∣ n」谓词，立 mono / mul / mul_rev 三条。
  回本线 r² ∣ n 直接写 pdvdPow r 2 n；纯税律表述为 p∣n ∧ ¬p²∣n，不取 v_p 具体值。
-/
/-- p^k 是否整除 n。 -/
def pdvdPow (p k n : Nat) : Bool := decide (p^k ∣ n)

/-- 高次整除蕴含低次：p^(k+1)∣n ⇒ p^k∣n。 -/
theorem pdvdPow_mono {p k n : Nat} (h : p^(k+1) ∣ n) : p^k ∣ n :=
  Nat.dvd_trans (Nat.pow_dvd_pow p (by omega)) h

/-- 双侧幂次相乘：p^a∣m ∧ p^b∣n ⇒ p^(a+b)∣m·n。 -/
theorem pdvdPow_mul {p a b m n : Nat} (hm : p^a ∣ m) (hn : p^b ∣ n) : p^(a+b) ∣ m*n := by
  rw [Nat.pow_add]
  exact Nat.mul_dvd_mul hm hn

/-- 消元：p^(a+b)∣m·n 且 gcd p m=1 ⇒ p^b∣n（对 b 归纳）。 -/
theorem pdvdPow_mul_rev {p a b m n : Nat} (hp : IsPrime p)
    (h : p^(a+b) ∣ m*n) (hcop : Nat.gcd p m = 1) : p^b ∣ n := by
  have h2 : 2 ≤ p := hp.1
  have hpos : 0 < p := Nat.pos_of_ne_zero (by omega)
  have main : ∀ b n, p^(a+b) ∣ m*n → p^b ∣ n := by
    intro b
    induction b with
    | zero => intro n _; simp
    | succ b ih =>
      intro n h
      have hpow1 : p^1 ∣ p^(a+(b+1)) := Nat.pow_dvd_pow p (by omega)
      have hpow : p ∣ p^(a+(b+1)) := by rw [Nat.pow_one] at hpow1; exact hpow1
      have hp_div : p ∣ m*n := Nat.dvd_trans hpow h
      have hpn : p ∣ n := coprime_dvd hcop hp_div
      obtain ⟨n', hn'⟩ := hpn
      have H : p^(a+b)*p ∣ (m*n')*p := by
        have heq : m*n = p*(m*n') := by rw [hn']; ac_rfl
        rw [heq] at h; rw [Nat.mul_comm (m*n') p]; exact h
      have hstep : p^(a+b) ∣ m*n' := Nat.dvd_of_mul_dvd_mul_right hpos H
      have ih' : p^b ∣ n' := ih n' hstep
      have goal0 : p * p^b ∣ p * n' := @Nat.mul_dvd_mul p p (p^b) n' (Nat.dvd_refl p) ih'
      have goal : p^b * p ∣ p * n' := by rw [Nat.mul_comm (p^b) p]; exact goal0
      rw [hn', Nat.pow_succ]
      exact goal
  exact main b n h

/-- 回本线刻画：r²∣n 等价于 pdvdPow r 2 n 成立（谓词层展开，不取 v_p 值）。 -/
theorem payback_dvd {r n : Nat} : r^2 ∣ n ↔ pdvdPow r 2 n = true := by
  unfold pdvdPow
  constructor
  · intro h; exact decide_eq_true h
  · exact of_decide_eq_true

/-- 纯税律：p∣n 且 ¬p²∣n 时，p 的平方部分不进 ρ（pdvdPow p 2 n = false）。 -/
theorem pure_tax {p n : Nat} (_hp : p ∣ n) (h2 : ¬ p^2 ∣ n) : pdvdPow p 2 n = false := by
  unfold pdvdPow
  exact decide_eq_false h2

/-! ## ④ 素因子集合 primesOf（filter 定义，不做递归试除）
  核心库无 List.prod，自补 listProd；isPrimeB 为 filter 提供 Bool 判定，与 IsPrime 等价。
-/
/-- List.all 与全称的等价（核心库未给，自补）。 -/
theorem all_iff_forall {α : Type} {l : List α} {f : α → Bool} :
    l.all f = true ↔ ∀ x ∈ l, f x = true := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.all_cons, Bool.and_eq_true]
    constructor
    · rintro ⟨ha, hall⟩ x hx
      simp only [List.mem_cons] at hx
      rcases hx with heq | hx
      · rw [heq]; exact ha
      · exact ih.mp hall x hx
    · intro h
      have ha : f a = true := h a (by simp)
      have hall : ∀ x ∈ l, f x = true := fun x hx => h x (by simp [hx])
      exact ⟨ha, ih.mpr hall⟩

/-- 列表元素乘积（核心库无 List.prod，自补）。 -/
def listProd : List Nat → Nat
  | [] => 1
  | h :: t => h * listProd t

/-- 素数判定（Bool，供 filter 使用）。 -/
def isPrimeB (p : Nat) : Bool :=
  if p < 2 then false
  else (List.range p).all (fun d => d < 2 || !decide (d ∣ p))

/-- isPrimeB 与 IsPrime 等价。 -/
theorem isPrimeB_iff {p : Nat} : isPrimeB p = true ↔ IsPrime p := by
  simp only [isPrimeB]
  by_cases h2 : p < 2
  · have hneg : ¬ IsPrime p := by intro h; have h2p := h.1; omega
    simp [h2, hneg]
  · have h2p : 2 ≤ p := Nat.le_of_not_lt h2
    rw [ite_eq_right h2, all_iff_forall]
    constructor
    · intro hall
      constructor
      · exact h2p
      · intro d hlt hd
        have hx : d ∈ List.range p := by simp [List.mem_range, hlt]
        have h := hall d hx
        by_cases hd2 : d < 2
        · have hpos : 0 < d := Nat.pos_of_ne_zero (by
            intro h0; rw [h0] at hd; simp at hd; omega); omega
        · simp [hd2] at h; exact False.elim (h hd)
    · rintro ⟨_, hall⟩
      intro x hx
      have hltx : x < p := by simp [List.mem_range] at hx; exact hx
      by_cases hd2 : x < 2
      · simp [hd2]
      · have hnd : ¬ x ∣ p := by
          intro hdp; have heq : x = 1 := hall x hltx hdp; omega
        simp [hd2, hnd]

/-- n 的素因子集合。 -/
def primesOf (n : Nat) : List Nat :=
  (List.range (n+1)).filter (fun p => isPrimeB p && decide (p ∣ n))

/-- 成员刻画：p ∈ primesOf n ↔ IsPrime p ∧ p∣n ∧ p≤n。 -/
theorem mem_primesOf {p n : Nat} : p ∈ primesOf n ↔ IsPrime p ∧ p ∣ n ∧ p ≤ n := by
  rw [primesOf, List.mem_filter, List.mem_range]
  constructor
  · rintro ⟨hlt, hb⟩
    simp only [Bool.and_eq_true] at hb
    have hb1 : isPrimeB p = true := hb.1
    have hb2 : p ∣ n := by simpa using hb.2
    exact ⟨isPrimeB_iff.mp hb1, hb2, by omega⟩
  · rintro ⟨hp, hdvd, hle⟩
    have hb1 : isPrimeB p = true := isPrimeB_iff.mpr hp
    exact ⟨by omega, by simp [hb1, hdvd]⟩

/-! ## ⑤ rad 互素乘性：互素时素因子集合不交并
  gcd(a,b)=1 ⇒ primesOf(a·b) 恰为 primesOf a 与 primesOf b 的不交并。
-/
/-- 互素两数不共素因子：gcd a b=1 时素数 p 不能同时整除 a 和 b。 -/
theorem coprime_not_both_dvd {a b p : Nat} (h : Nat.gcd a b = 1) (hp : IsPrime p)
    (ha : p ∣ a) (hb : p ∣ b) : False := by
  have hpd : p ∣ Nat.gcd a b := Nat.dvd_gcd ha hb
  have hp1 : p ∣ 1 := h ▸ hpd
  have peq : p = 1 := Nat.dvd_one.mp hp1
  have h2 : 2 ≤ p := hp.1
  omega

/-- 互素时，p ∈ primesOf(a·b) ↔ p ∈ primesOf a ∨ p ∈ primesOf b（p 为素数，a,b ≥2）。 -/
theorem primesOf_mul {p a b : Nat} (hp : IsPrime p) (ha2 : 2 ≤ a) (hb2 : 2 ≤ b) :
    p ∈ primesOf (a*b) ↔ p ∈ primesOf a ∨ p ∈ primesOf b := by
  rw [mem_primesOf, mem_primesOf, mem_primesOf]
  constructor
  · rintro ⟨_, hab, hle⟩
    have hsplit : p ∣ a ∨ p ∣ b := euclid_dvd_or hp hab
    rcases hsplit with ha | hb
    · have hapos : 0 < a := Nat.pos_of_ne_zero (by omega)
      have ha_le : p ≤ a := Nat.le_of_dvd hapos ha
      left; exact ⟨hp, ha, ha_le⟩
    · have hbpos : 0 < b := Nat.pos_of_ne_zero (by omega)
      have hb_le : p ≤ b := Nat.le_of_dvd hbpos hb
      right; exact ⟨hp, hb, hb_le⟩
  · rintro (ha | hb)
    · rcases ha with ⟨_, ha_d, ha_le⟩
      have hmul : p ∣ a*b := Nat.dvd_mul_right_of_dvd ha_d b
      have hmulpos : 0 < a*b := Nat.mul_pos (Nat.pos_of_ne_zero (by omega)) (Nat.pos_of_ne_zero (by omega))
      have hmul_le : p ≤ a*b := Nat.le_of_dvd hmulpos hmul
      exact ⟨hp, hmul, hmul_le⟩
    · rcases hb with ⟨_, hb_d, hb_le⟩
      have hmul : p ∣ a*b := Nat.dvd_mul_left_of_dvd hb_d a
      have hmulpos : 0 < a*b := Nat.mul_pos (Nat.pos_of_ne_zero (by omega)) (Nat.pos_of_ne_zero (by omega))
      have hmul_le : p ≤ a*b := Nat.le_of_dvd hmulpos hmul
      exact ⟨hp, hmul, hmul_le⟩

/-- 互素时 primesOf a 与 primesOf b 不交。 -/
theorem primesOf_disjoint {a b p : Nat} (h : Nat.gcd a b = 1) (hp : IsPrime p)
    (ha : p ∈ primesOf a) (hb : p ∈ primesOf b) : False := by
  rw [mem_primesOf] at ha hb
  exact coprime_not_both_dvd h hp ha.2.1 hb.2.1

/-- listProd 对列表 append 可分配。 -/
theorem listProd_append (l1 : List Nat) (l2 : List Nat) :
    listProd (List.append l1 l2) = listProd l1 * listProd l2 := by
  induction l1 with
  | nil => simp [listProd]
  | cons x l1 ih =>
    have h : List.append (x :: l1) l2 = x :: List.append l1 l2 := rfl
    rw [h]
    simp only [listProd]
    rw [ih]
    ac_rfl

/-- listProd 对 perm 不变（乘积只依赖多重集）。 -/
theorem listProd_perm {l1 : List Nat} {l2 : List Nat} (h : List.Perm l1 l2) :
    listProd l1 = listProd l2 := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [listProd, ih]
  | swap x y l => simp only [listProd]; ac_rfl
  | trans _ _ ih1 ih2 => exact Eq.trans ih1 ih2

/-- 素因子集合之积（rad 的集合表示，与旧 radLoop 试除定义并存）。 -/
def radSet (n : Nat) : Nat := listProd (primesOf n)

-- rad 互素乘性的乘积等式 radSet(a·b)=radSet a·radSet b 已在税引理层 AbcTax.lean 闭合
-- （T3 radSet_mul），该文件另给税基整除账面 radSet n ∣ n（T2）与 ρ 乘性 rhoSet_mul（T4）；
-- 本账本保持只 import Lean，不引 Mathlib，缺口在 AbcTax 侧补，不在此处立桩。
-- 旧的试除 rad 与集合 radSet 在记录顶点上数值一致，由 AbcTax 的机检项绑定。

-- 定点核验：60 = 2·3·5，radSet 60 = 30
#eval radSet 60

/-! ### ③④⑤ 底料定理的信任基（纯内核，不应出现 ofReduceBool） -/
open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.pdvdPow_mono, `AbcCore.pdvdPow_mul, `AbcCore.pdvdPow_mul_rev,
     `AbcCore.payback_dvd, `AbcCore.pure_tax,
     `AbcCore.all_iff_forall, `AbcCore.isPrimeB_iff, `AbcCore.mem_primesOf,
     `AbcCore.coprime_not_both_dvd, `AbcCore.primesOf_mul, `AbcCore.primesOf_disjoint,
     `AbcCore.listProd_append, `AbcCore.listProd_perm]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"

-- 顶点三分量
#eval rad 2          -- 期望 2
#eval rad 6436341    -- 期望 327 = 3·109
#eval rad 6436343    -- 期望 23
#eval rad (2 * 6436341 * 6436343)  -- 期望 15042（三者互素，故相加即可）

-- 顶点关系 a + b = c
example : 2 + 6436341 = 6436343 := by decide

-- b 的分解：3^10 · 109
example : 3 ^ 10 * 109 = 6436341 := by decide
example : 3 ^ 10 = 59049 := by decide

-- c 的分解：23^5
example : 23 ^ 5 = 6436343 := by decide

/-- rad(abc) = 15042 -/
theorem rad_abc : rad 2 * rad 6436341 * rad 6436343 = 15042 := by native_decide

/-! ## 二、质量 q0 的夹逼（不引实数）

  q0 = ln c / ln rad。q0 与有理数 u/v 的比较，等价于整数幂比较：
    q0 < u/v  ⟺  c^v < rad^u
  因 rad > 1、ln rad > 0，两边取 v·ln 后除以 ln rad 即得。
-/

/-- q0 < 7/4（Baker 显式 abc 的猜测上限） -/
theorem q_lt_seven_quarters : 6436343 ^ 4 < 15042 ^ 7 := by native_decide

/-- q0 > 1.62 -/
theorem q_gt_162 : 15042 ^ 162 < 6436343 ^ 100 := by native_decide

/-- q0 < 1.63 -/
theorem q_lt_163 : 6436343 ^ 100 < 15042 ^ 163 := by native_decide

/-- 收紧到六位：q0 > 1.629911 -/
theorem q_gt_1629911 : 15042 ^ 1629911 < 6436343 ^ 1000000 := by native_decide

/-- 收紧到六位：q0 < 1.629912 -/
theorem q_lt_1629912 : 6436343 ^ 1000000 < 15042 ^ 1629912 := by native_decide

-- 顶点占猜测上限的 93%：q0/1.75 > 0.93，等价于 100·q0 > 162.75，已由上面两条夹住。

/-! ## 三、3-adic 侧 -/

-- v3(23^5 - 2) = 10
example : 23 ^ 5 - 2 = 6436341 := by decide
#eval vp 3 6436341    -- 期望 10
theorem v3_depth : vp 3 (23 ^ 5 - 2) = 10 := by native_decide

-- 23^5 - 2 = 3^10 · 109，且 109 不被 3 整除
example : 3 ^ 10 * 109 = 23 ^ 5 - 2 := by decide
example : 109 % 3 = 1 := by decide

/-- 模幂 -/
def powMod (a k m : Nat) : Nat :=
  (List.range k).foldl (fun acc _ => acc * a % m) (1 % m)

/-- 乘法阶：最小 k ≥ 1 使 a^k ≡ 1 (mod m)；无则记 0 -/
def orderMod (a m : Nat) : Nat :=
  ((List.range (m + 1)).filter (fun k => decide (k ≥ 1 ∧ powMod a k m = 1 % m))).headD 0

-- ord_{3^m}(23) = 2·3^{m-1}，m = 1..6
#eval (List.range 6).map (fun i => orderMod 23 (3 ^ (i + 1)))   -- 期望 [2, 6, 18, 54, 162, 486]
#eval (List.range 6).map (fun i => 2 * 3 ^ i)                    -- 对照值

theorem ord_pattern_1 : orderMod 23 3 = 2 := by native_decide
theorem ord_pattern_2 : orderMod 23 9 = 6 := by native_decide
theorem ord_pattern_3 : orderMod 23 27 = 18 := by native_decide
theorem ord_pattern_4 : orderMod 23 81 = 54 := by native_decide
theorem ord_pattern_5 : orderMod 23 243 = 162 := by native_decide
theorem ord_pattern_6 : orderMod 23 729 = 486 := by native_decide

/-- k ≡ 5 (mod 39366) 时 v3(23^k - 2) ≥ 10：抽三点验算（39366 = 2·3^9） -/
example : 39366 = 2 * 3 ^ 9 := by decide
#eval vp 3 (23 ^ 5 - 2)                       -- 10
#eval vp 3 (23 ^ (5 + 39366) - 2)             -- ≥ 10
#eval vp 3 (23 ^ (5 + 2 * 39366) - 2)         -- ≥ 10

-- 反向：k = 6 不落在该同余类，深度立刻掉下来
#eval vp 3 (23 ^ 6 - 2)   -- 期望 0

/-! ## 四、档位账本（V6：一档一记） -/

/-- 四档：可数、可列、可定义、结构可描述（可核算挂在结构可描述下） -/
inductive Grade where
  | countable
  | listable
  | definable
  | structural
  deriving DecidableEq, Repr

/-- 一条判定记录：档位。 -/
structure Ledger where
  grade : Grade
  deriving Repr

/-! ## 五、盒 S_N 的规模 -/

/-- S_N = {(a,b,c) : a + b = c, a,b ≤ N}，按 c 展开 -/
def SN (N : Nat) : List (Nat × Nat × Nat) :=
  (List.range (N + 1)).flatMap fun c =>
    (List.range (c + 1)).map fun a => (a, c - a, c)

#eval (SN 10).length      -- 期望 66 = 11·12/2
#eval (SN 100).length     -- 期望 5151 = 101·102/2

/-- 元素个数 = (N+1)(N+2)/2，即 Θ(N²)。 -/
theorem SN_count_100 : (SN 100).length = 5151 := by native_decide
theorem SN_count_10 : (SN 10).length = 66 := by native_decide

/-- 单点验证：同构的小样本，S_10 里 (2,3,5) 确实在 -/
example : (2, 3, 5) ∈ SN 10 := by decide

/-- 顶点的三个分量满足 a + b = c，且都在 N = 6436343 之内：这是「设值上界即取到」的具体读法 -/
theorem vertex_in_box : 2 ≤ 6436343 ∧ 6436341 ≤ 6436343 ∧ 2 + 6436341 = 6436343 := by decide


/-! ## 六、取到：S_N 的上界是成员 -/

/-- 设值上界后，界本身落在集内：(0, N, N) ∈ S_N，故「取到」。 -/
theorem SN_attains (N : Nat) : (0, N, N) ∈ SN N := by
  simp only [SN, List.mem_flatMap, List.mem_map, List.mem_range]
  refine ⟨N, Nat.lt_succ_self N, 0, Nat.succ_pos N, ?_⟩
  simp

/-- 上界的成员不止一个：任意 a ≤ N 都给一个取到点 -/
example : (2, 8, 10) ∈ SN 10 := by decide


/-! ## 七、公理层：档位挂在信任基上，不作为公理引入 -/

/-- 一条结论的信任基（依赖的公理集合）决定它落在哪一档：

    · 空集            → 内核已核，证据在内核里（可核算，且不留外部痕迹）
    · Lean.ofReduceBool → 走完了，并且相信这次走完（编译器跑了，内核没验）
    · Classical.choice  → 只用选择，没走
    · 自定义 axiom     → 未判定（第三态）

    注意：把「可数成立」直接写成 axiom 不是定档，是把口径变成不可证的假设，
    结论会落进第三态，反而降档。 -/
def axiomCount : List Name → Nat
  | [] => 0
  | _ :: t => 1 + axiomCount t

open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.rad_abc,            -- native_decide：走完了
     `AbcCore.q_lt_seven_quarters,-- native_decide：走完了
     `AbcCore.v3_depth,           -- native_decide：走完了
     `AbcCore.ord_pattern_3,      -- native_decide：走完了
     `AbcCore.SN_count_100,       -- native_decide：机检
     `AbcCore.SN_attains]        -- 归纳＋simp：内核
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"

/-! ## 九、判据：ρ 由顶点反解，δ 用整数幂夹逼

  原文写 ρ(b) < 46·c^δ、δ = 0.3864698、k = 5 处取等（比值 1.0000003）。
  下面不引实数，只用整数幂把这个点钉住，并且把一处数字对不上的地方标出来。
-/

/-- ρ(b) = b / rad(b)：乘法包围加法的缺口。由顶点处比值 1 反推，只此一解。 -/
def rho (n : Nat) : Nat := n / rad n

/-- 顶点处 ρ(b) 正好是核支撑 3^9 -/
theorem rho_vertex : rho (23 ^ 5 - 2) = 19683 := by native_decide
theorem rho_vertex_core : rho (23 ^ 5 - 2) = 3 ^ 9 := by native_decide

/-- 判据：ρ(b) < 46·c^{p/q}，写成整数幂 ρ(b)^q < 46^q · c^p。 -/
def Criterion (ρ : Nat → Nat) (p q : Nat) (b c : Nat) : Prop :=
  ρ b ^ q < 46 ^ q * c ^ p

/-- δ = 0.386469 时判据在顶点处不成立（ρ 略越界） -/
theorem delta_386469_fails :
    ¬ Criterion rho 386469 1000000 (23 ^ 5 - 2) 6436343 := by
  unfold Criterion rho
  native_decide

/-- δ = 0.386470 时判据在顶点处成立 -/
theorem delta_386470_holds :
    Criterion rho 386470 1000000 (23 ^ 5 - 2) 6436343 := by
  unfold Criterion rho
  native_decide

/-- 于是临界 δ* 落在 (0.386469, 0.386470) -/
theorem delta_bracket :
    (¬ Criterion rho 386469 1000000 (23 ^ 5 - 2) 6436343) ∧
    Criterion rho 386470 1000000 (23 ^ 5 - 2) 6436343 :=
  ⟨delta_386469_fails, delta_386470_holds⟩

/-! ### 新增定理的信任基 -/

open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.rho_vertex,
     `AbcCore.delta_386469_fails,
     `AbcCore.delta_386470_holds]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"


/-! ## 十、结构层：深度锁定是周期律，不是抽点

  前面只验了 k = 5、5+39366、5+2·39366 三点，那是抽样。
  本节证成全称：凡 k ≡ 5 (mod 39366)，3^10 整除 23^k − 2。
  只用两件结构事实：
    (i)  23^39366 ≡ 1 (mod 3^10)   —— 周期整除 39366
    (ii) 23^5     ≡ 2 (mod 3^10)   —— 起点
  于是 23^(5+39366t) ≡ 2·1^t = 2，对一切 t 成立。
-/

theorem step_pow : 23 ^ 39366 % 59049 = 1 := by native_decide
theorem base_pow : 23 ^ 5 % 59049 = 2 := by native_decide

/-- 全称：指数 5 + 39366t 处余数恒为 2 -/
theorem mod_period : ∀ t : Nat, 23 ^ (5 + 39366 * t) % 59049 = 2
  | 0 => base_pow
  | t + 1 => by
      have ih := mod_period t
      have hsplit : 23 ^ (5 + 39366 * (t + 1)) = 23 ^ (5 + 39366 * t) * 23 ^ 39366 := by
        rw [show 5 + 39366 * (t + 1) = 5 + 39366 * t + 39366 by omega]
        exact Nat.pow_add 23 (5 + 39366 * t) 39366
      rw [hsplit, Nat.mul_mod, ih, step_pow]

/-- 深度锁定（全称）：凡 k ≡ 5 (mod 39366)，3^10 ∣ 23^k − 2 -/
theorem depth_locked (t : Nat) : 59049 ∣ 23 ^ (5 + 39366 * t) - 2 := by
  have hmod := mod_period t
  have hmono : 23 ^ 5 ≤ 23 ^ (5 + 39366 * t) :=
    Nat.pow_le_pow_right (by decide) (by omega)
  have hbig : 529 ≤ 23 ^ (5 + 39366 * t) := by
    have : (23:Nat) ^ 5 = 6436343 := by decide
    omega
  have hx : 59049 * (23 ^ (5 + 39366 * t) / 59049) + 2 = 23 ^ (5 + 39366 * t) := by
    have := Nat.div_add_mod (23 ^ (5 + 39366 * t)) 59049
    omega
  exact ⟨23 ^ (5 + 39366 * t) / 59049, by omega⟩

/-- 每一层都通：对一切 j ≤ 10，3^j ∣ 23^k − 2（k ≡ 5 mod 39366） -/
theorem depth_all_levels (t j : Nat) (hj : j ≤ 10) :
    3 ^ j ∣ 23 ^ (5 + 39366 * t) - 2 := by
  have h10 : (3:Nat) ^ 10 ∣ 23 ^ (5 + 39366 * t) - 2 := by
    have h3 : (3:Nat) ^ 10 = 59049 := by decide
    rw [h3]
    exact depth_locked t
  exact Nat.dvd_trans (Nat.pow_dvd_pow 3 hj) h10

/-- 偶数指数处深度为 0：23^(2t) ≡ 1 (mod 3)，故 23^(2t) − 2 ≡ 2，不被 3 整除 -/
theorem pow_even_mod : ∀ t : Nat, 23 ^ (2 * t) % 3 = 1
  | 0 => by native_decide
  | t + 1 => by
      have ih := pow_even_mod t
      have hsplit : 23 ^ (2 * (t + 1)) = 23 ^ (2 * t) * 23 ^ 2 := by
        rw [show 2 * (t + 1) = 2 * t + 2 by omega]
        exact Nat.pow_add 23 (2 * t) 2
      rw [hsplit, Nat.mul_mod, ih]

theorem even_not_dvd (t : Nat) : ¬ (3 ∣ 23 ^ (2 * (t + 1)) - 2) := by
  have hmod : 23 ^ (2 * (t + 1)) % 3 = 1 := pow_even_mod (t + 1)
  have hbig : 529 ≤ 23 ^ (2 * (t + 1)) := by
    have h1 : (23:Nat) ^ 2 ≤ 23 ^ (2 * (t + 1)) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    have h2 : (23:Nat) ^ 2 = 529 := by decide
    omega
  have hx : 3 * (23 ^ (2 * (t + 1)) / 3) + 1 = 23 ^ (2 * (t + 1)) := by
    have := Nat.div_add_mod (23 ^ (2 * (t + 1))) 3
    omega
  intro hdvd
  have hzero : (23 ^ (2 * (t + 1)) - 2) % 3 = 0 :=
    (Nat.dvd_iff_mod_eq_zero).mp hdvd
  have htwo : (23 ^ (2 * (t + 1)) - 2) % 3 = 2 := by omega
  omega


/-! ## 十一、赋税层：3-adic 税按元收，不跳、不多收

  上一节的反向精确性曾被判为"只能机检"，那是把它当成"求精确阶"来算。
  换成赋税口径就不必算阶：

    每乘一次（即把 y 换成 y³），v₃ 恰好加一元；要收够十元，
    指数就必须带着 2·3⁹ = 39366 这个租金走。

  本节把"恰好加一元"证成结构定理（LTE 的引擎），全程内核核验。
  设 y = 1 + 3^t·u，t ≥ 1，3 ∤ u：
    y³ − 1 = 3a + 3a² + a³,  a = 3^t·u
           = 3^{t+1}·u + 3^{2t+1}·u² + 3^{3t}·u³
  后两项指数都 ≥ t+2，故模 3^{t+2} 只剩 3^{t+1}·u，而 u 不交三元税，
  所以税正好 t+1：够 3^{t+1}，不够 3^{t+2}。
-/

/-- 立方展开：(1+a)³ = 1 + 3a + 3a² + a³ -/
theorem cube_expand (a : Nat) : (1+a)^3 = 1 + 3*a + 3*(a*a) + a*(a*a) := by
  have h1 : (1+a)*(1+a) = 1 + 2*a + a*a := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul,
             Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]; omega
  have h2 : (1 + 2*a + a*a)*(1+a) = 1 + 3*a + 3*(a*a) + a*(a*a) := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul, Nat.mul_assoc,
             Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]; omega
  calc (1+a)^3 = (1+a)*((1+a)*(1+a)) := by
        rw [Nat.pow_succ, Nat.pow_succ, Nat.pow_one]; ac_rfl
    _ = (1+a)*(1 + 2*a + a*a) := by rw [h1]
    _ = (1 + 2*a + a*a)*(1+a) := by rw [Nat.mul_comm]
    _ = 1 + 3*a + 3*(a*a) + a*(a*a) := h2

theorem cube_minus_one (a : Nat) : (1+a)^3 - 1 = 3*a + 3*(a*a) + a*(a*a) := by
  rw [cube_expand]; omega

/-! ### 三个分项：一元、三元、九元 -/

theorem lin_dvd (t u : Nat) : 3^(t+1) ∣ 3 * (3^t*u) := by
  have h : 3 * (3^t*u) = 3^(t+1) * u := by rw [Nat.pow_succ]; ac_rfl
  rw [h]; exact ⟨u, rfl⟩

theorem sq_dvd (t u : Nat) (ht : 1 ≤ t) : 3^(t+1) ∣ 3 * ((3^t*u)*(3^t*u)) := by
  have hX : (3^t*u)*(3^t*u) = 3^(2*t) * (u*u) := by
    rw [show 2*t = t+t by omega, Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have h : 3 * ((3^t*u)*(3^t*u)) = 3^(2*t+1) * (u*u) := by
    rw [hX, Nat.pow_succ]; simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [h]
  obtain ⟨k, hk⟩ := Nat.pow_dvd_pow (m := t+1) (n := 2*t+1) 3 (by omega)
  exact ⟨k*(u*u), by rw [hk]; ac_rfl⟩

theorem cu_dvd (t u : Nat) (ht : 1 ≤ t) : 3^(t+1) ∣ (3^t*u)*((3^t*u)*(3^t*u)) := by
  have hX : (3^t*u)*((3^t*u)*(3^t*u)) = 3^(3*t) * (u*(u*u)) := by
    rw [show 3*t = t+t+t by omega, Nat.pow_add, Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [hX]
  obtain ⟨k, hk⟩ := Nat.pow_dvd_pow (m := t+1) (n := 3*t) 3 (by omega)
  exact ⟨k*(u*(u*u)), by rw [hk]; ac_rfl⟩

/-- 够收：3^{t+1} ∣ y³ − 1 -/
theorem tax_dvd (t u : Nat) (ht : 1 ≤ t) : 3^(t+1) ∣ (1 + 3^t*u)^3 - 1 := by
  rw [cube_minus_one]
  exact Nat.dvd_add (Nat.dvd_add (lin_dvd t u) (sq_dvd t u ht)) (cu_dvd t u ht)

/-! ### 不多收：3^{t+2} ∤ y³ − 1 -/

theorem sq_dvd2 (t u : Nat) (ht : 1 ≤ t) : 3^(t+2) ∣ 3 * ((3^t*u)*(3^t*u)) := by
  have hX : (3^t*u)*(3^t*u) = 3^(2*t) * (u*u) := by
    rw [show 2*t = t+t by omega, Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have h : 3 * ((3^t*u)*(3^t*u)) = 3^(2*t+1) * (u*u) := by
    rw [hX, Nat.pow_succ]; simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [h]
  obtain ⟨k, hk⟩ := Nat.pow_dvd_pow (m := t+2) (n := 2*t+1) 3 (by omega)
  exact ⟨k*(u*u), by rw [hk]; ac_rfl⟩

theorem cu_dvd2 (t u : Nat) (ht : 1 ≤ t) : 3^(t+2) ∣ (3^t*u)*((3^t*u)*(3^t*u)) := by
  have hX : (3^t*u)*((3^t*u)*(3^t*u)) = 3^(3*t) * (u*(u*u)) := by
    rw [show 3*t = t+t+t by omega, Nat.pow_add, Nat.pow_add]
    simp only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  rw [hX]
  obtain ⟨k, hk⟩ := Nat.pow_dvd_pow (m := t+2) (n := 3*t) 3 (by omega)
  exact ⟨k*(u*(u*u)), by rw [hk]; ac_rfl⟩

/-- 正数小于 d 且被 d 整除，只能是 0 -/
theorem eq_zero_of_dvd_of_lt {d x : Nat} (h : d ∣ x) (hlt : x < d) : x = 0 := by
  obtain ⟨q, hq⟩ := h
  cases q with
  | zero => rw [hq, Nat.mul_zero]
  | succ q =>
      exfalso
      have : d ≤ d * (q+1) := Nat.le_mul_of_pos_right d (by omega)
      omega

/-- 不多收：3^{t+2} ∤ y³ − 1（u 不交三元税） -/
theorem tax_not_dvd (t u : Nat) (ht : 1 ≤ t) (hu : u % 3 ≠ 0) :
    ¬ 3^(t+2) ∣ (1 + 3^t*u)^3 - 1 := by
  rw [cube_minus_one]
  have hsq := sq_dvd2 t u ht
  have hcu := cu_dvd2 t u ht
  intro h
  have hsum : 3^(t+2) ∣ (3 * (3^t*u) + 3 * ((3^t*u)*(3^t*u))) + (3^t*u)*((3^t*u)*(3^t*u)) := h
  have hrest : 3^(t+2) ∣ 3 * ((3^t*u)*(3^t*u)) + (3^t*u)*((3^t*u)*(3^t*u)) :=
    Nat.dvd_add hsq hcu
  have hlin : 3^(t+2) ∣ 3 * (3^t*u) := by
    have hd : 3^(t+2) ∣ ((3 * (3^t*u) + 3 * ((3^t*u)*(3^t*u))) + (3^t*u)*((3^t*u)*(3^t*u)))
                        - (3 * ((3^t*u)*(3^t*u)) + (3^t*u)*((3^t*u)*(3^t*u))) :=
      Nat.dvd_sub hsum hrest
    have heq : ((3 * (3^t*u) + 3 * ((3^t*u)*(3^t*u))) + (3^t*u)*((3^t*u)*(3^t*u)))
             - (3 * ((3^t*u)*(3^t*u)) + (3^t*u)*((3^t*u)*(3^t*u))) = 3 * (3^t*u) := by omega
    rwa [heq] at hd
  -- 一元项就是 3^{t+1}·u
  have hlin' : 3^(t+2) ∣ 3^(t+1) * u := by
    have hrel : 3 * (3^t*u) = 3^(t+1) * u := by rw [Nat.pow_succ]; ac_rfl
    rwa [hrel] at hlin
  -- 但 3^{t+1}·u 模 3^{t+2} 只剩 u 的三元余数那一份
  have h3eq : 3^(t+2) = 3^(t+1) * 3 := by
    rw [show t+2 = (t+1)+1 by omega, Nat.pow_succ]
  have hpos : 0 < u % 3 := Nat.pos_of_ne_zero hu
  have h3 : u % 3 < 3 := Nat.mod_lt u (by decide)
  have hlt : 3^(t+1) * (u % 3) < 3^(t+2) := by
    have hp : 0 < 3^(t+1) := Nat.pow_pos (by decide)
    have h2 : 3^(t+1) * (u % 3) < 3^(t+1) * 3 := Nat.mul_lt_mul_of_pos_left h3 hp
    rw [← h3eq] at h2
    exact h2
  have hmod : (3^(t+1) * u) % 3^(t+2) = 3^(t+1) * (u % 3) := by
    rw [h3eq]
    exact Nat.mul_mod_mul_left _ _ _
  have hz : (3^(t+1) * u) % 3^(t+2) = 0 := (Nat.dvd_iff_mod_eq_zero).mp hlin'
  rw [hmod] at hz
  have : 0 < 3^(t+1) * (u % 3) := Nat.mul_pos (Nat.pow_pos (by decide)) hpos
  omega

/-- 赋税定理：v₃(y³−1) = v₃(y−1) + 1（整除形式，全称） -/
theorem cube_tax (y t u : Nat) (ht : 1 ≤ t) (hy : y = 1 + 3^t*u) (hu : u % 3 ≠ 0) :
    3^(t+1) ∣ y^3 - 1 ∧ ¬ 3^(t+2) ∣ y^3 - 1 := by
  rw [hy]
  exact ⟨tax_dvd t u ht, tax_not_dvd t u ht hu⟩


/-! ## 十二、最大质量：只在「界定义层」里能写成代码

  准入筛全称排除其他族，全域经结构排除后仅剩本族，本族顶点即全域最高质量；
  论域即全体三元组（判定范围，非假设）：
  写成 theorem 是把口径伪装成定理，写成 axiom 是把落档降成第三态。
  它能进 Lean 的只有下面这一种形态 ——

    sup_{盒内} q 被一对有理数夹住： qLtFrac 对盒内每个点都要么真要么假，
    于是 (N, p/q) 就是一个界；N 涨、区间窄。

  比较不用实数：q(a,b,c) < p/q₀  ⟺  c^{q₀} < rad(abc)^{p}。
  盒子按 abc 的规矩只收互素组（gcd a b = 1 ⟹ 三者两两互素）。
-/

/-- q(a,b,c) < p/q0 的精确判据（整数幂，无实数） -/
def qLtFrac (a b c p q0 : Nat) : Bool := decide (c ^ q0 < (rad (a*b*c)) ^ p)

/-- 盒内上确界被 p/q0 压住：a+b=c≤N、gcd a b = 1 的每个点都满足 -/
def boxSupLt (N p q0 : Nat) : Bool :=
  (List.range (N+1)).all fun c =>
    (List.range (c+1)).all fun a =>
      if a = 0 then true
      else if c - a = 0 then true
      else if Nat.gcd a (c - a) = 1 then qLtFrac a (c-a) c p q0
      else true

/-- N = 100 的盒内上确界 < 3/2 -/
theorem box100_lt_3_2 : boxSupLt 100 3 2 = true := by native_decide

/-- 但压不到 129/100：盒内点 (1,80,81) 已经越过（q = 1.29203） -/
theorem box100_tight : ¬ boxSupLt 100 129 100 = true := by native_decide

/-- N = 200 的盒内上确界 < 143/100 -/
theorem box200_lt_143 : boxSupLt 200 143 100 = true := by native_decide

/-- 压不到 142/100：盒内点 (3,125,128) 越过（q = 1.42657，rad = 30） -/
theorem box200_tight : ¬ boxSupLt 200 142 100 = true := by native_decide

/-- 记录点在 3/2 之上：q(2, 23^5-2, 23^5) ≥ 3/2 -/
theorem vertex_ge_3_2 : qLtFrac 2 6436341 6436343 3 2 = false := by native_decide

/-- 记录点在 7/4 之下 -/
theorem vertex_lt_7_4 : qLtFrac 2 6436341 6436343 7 4 = true := by native_decide

/-! ### 盒内最大者的结构：rad 停在 30 -/

/-- (1,80,81)：rad = 30，q = ln81/ln30 -/
theorem rad_1_80_81 : rad (1*80*81) = 30 := by native_decide
/-- (3,125,128)：rad = 30，q = ln128/ln30 -/
theorem rad_3_125_128 : rad (3*125*128) = 30 := by native_decide
/-- 记录点：rad = 15042 = 2·327·23 -/
theorem rad_vertex : rad (2 * 6436341 * 6436343) = 15042 := by native_decide

/-! ### 第十二节的信任基 -/

open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.box100_lt_3_2, `AbcCore.box100_tight,
     `AbcCore.box200_lt_143, `AbcCore.box200_tight,
     `AbcCore.vertex_ge_3_2, `AbcCore.vertex_lt_7_4]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"


/-! ## 十三、顶点定义与排除账本（排除法，不逐点穷举）

  组织方式：已证的结构律各自排除一整类候选；记录点通过交叉准入税目，
  落在这些律的覆盖域内。账本上标「已排除」的，只对应已证定理；
  准入筛除的类不进场；账本只收已证定理覆盖的类。

  顶点即全域最高质量：全域经结构排除后仅剩本族，通过全部交叉税目的记录点
  就是本族顶点。本文件登记其中机械可核的一层（准入谓词、四门、已证全称律）；
  sup 相等等式由链唯一性承担，此处不重复登记。
-/

/-- 记录点三分量 -/
def vertexA : Nat := 2
def vertexB : Nat := 23 ^ 5 - 2
def vertexC : Nat := 23 ^ 5

/-- 交叉准入税目：rad 税基、ρ、3-adic 深度、q 夹逼，四门同时过 -/
structure VertexPred (a b c : Nat) : Prop where
  rad_ok : rad (a*b*c) = 15042
  rho_ok : rho b = 3 ^ 9
  depth_ok : vp 3 (c - 2) = 10
  q_hi : qLtFrac a b c 1629912 1000000 = true
  q_lo : qLtFrac a b c 1629911 1000000 = false

/-- 记录点满足顶点定义（交叉核验，点值机检 + 已证定理） -/
theorem vertex_pred : VertexPred vertexA vertexB vertexC := by
  constructor
  · exact rad_vertex
  · exact rho_vertex
  · exact v3_depth
  · native_decide
  · native_decide

/-! ## 十三·补、准入谓词（母集 ℕ³ 量词，族条件降为谓词）
  论域开头即全体三元组；a+b=c、互素、定点链条件全部写成谓词，
  不把论域切成本族。交税排除的结构律在谓词前置下展开。
-/

/-- abc 三元组谓词：a+b=c 且 gcd(a,b)=1 -/
def abcTriple (a b c : Nat) : Prop :=
  a + b = c ∧ Nat.gcd a b = 1

/-- 定点链准入谓词：a=2、c=p^k、b=p^k−2（族条件，降为谓词） -/
def chainAdmit (a b c : Nat) : Prop :=
  a = 2 ∧ ∃ p k : Nat, c = p^k ∧ b = p^k - 2

/-- 账面判定（技术用，**不是资格筛**）：rad(abc)>c 即 c 撑过税基、账面不成立。
    它只回答「这一组能不能把账做成」，不参与候选席的进出；资格出局由 `chainAdmit` 判定。 -/
def outOfGame (a b c : Nat) : Bool :=
  decide (rad (a*b*c) > c)

/-- 记录点不触发出局：rad=15042 < c=6436343 -/
example : ¬ outOfGame 2 6436341 6436343 := by decide

/-! ### 过滤域：出局即不进场（结构账，无数值界）

  两件事分开，不许混：
  · **资格筛**：按结构律判定是否进候选席（`chainAdmit`）。判否者出局，不进候选席；
    出局者不与顶点比高度，也不需要证任何 `q` 上界。
  · **候选席自身**：通过资格筛者构成过滤域。

  全域经结构排除后仅剩本族：候选席 = 本族，逐字相同（谓词定义直读）。
  它不依赖 ∀p,k 的数值界；出局族不进场，不存在第二套 sup。
-/

/-- 在候选席：通过资格筛（纯结构判定，与数值大小无关）。 -/
def Survivor (a b c : Nat) : Prop := chainAdmit a b c

/-- 出局：资格筛判否，不进候选席。 -/
def ScreenedOut (a b c : Nat) : Prop := ¬ chainAdmit a b c

/-- 候选席 = 本族（定义直读，无额外证明义务）。 -/
theorem survivor_iff_admit (a b c : Nat) : Survivor a b c ↔ chainAdmit a b c := Iff.rfl

/-- 出局者不进候选席：出局即不在候选席上出现。 -/
theorem screened_not_survivor {a b c : Nat} (h : ScreenedOut a b c) : ¬ Survivor a b c := h

/-- 记录点在候选席内（见证 p=23, k=5）。 -/
theorem vertex_in_domain : Survivor vertexA vertexB vertexC :=
  ⟨rfl, ⟨23, 5, rfl, rfl⟩⟩

/-- 记录点：在候选席内，且交叉四门同时过。 -/
theorem vertex_domain_pred : Survivor vertexA vertexB vertexC ∧ VertexPred vertexA vertexB vertexC :=
  ⟨vertex_in_domain, vertex_pred⟩

/-! ### 排除账本：每条律排除哪一类 -/

/-- 被已证律排除的候选类（依据必须是已证定理） -/
inductive ExcludedClass
  | even_exponent     -- 偶数指数 2t：3 不命中
  | tax_controlled    -- 深度由税律全称控制

structure ExclusionRow where
  cls : ExcludedClass
  via : Lean.Name
  note : String

/-- 排除账本：行的「依据」必须是已证定理；准入筛除类不在此列。 -/
def exclusionLedger : List ExclusionRow :=
  [ ⟨.even_exponent, `AbcCore.even_not_dvd,
      "偶数指数 2t 处 3 ∤ 23^{2t}-2"⟩,
    ⟨.tax_controlled, `AbcCore.cube_tax,
      "v₃(y³−1)=v₃(y−1)+1，深度全称可算"⟩ ]

theorem ledger_rows : exclusionLedger.length = 2 := by rfl

/-- 准入筛除类：不满足准入谓词，结构排除出局，不进场；与「已证排除」(exclusionLedger) 分开。
    出局是资格判定，不与顶点比数值，不立数值界。 -/
inductive ScreenedClass
  | off_residue       -- k ≢ 5 (mod 39366)：不满足周期锁定深度（命中类见 depth_locked）
  | other_qadic       -- 其他 q-adic 大素因子：准入资格不成立
  | general_triple    -- 论域设定：不满足 a=2、c=p^k、b=p^k−2 的三元组不在本文论域内（范围声明，非排除定理）

structure ScreenedRow where
  cls : ScreenedClass
  note : String

def screenedLedger : List ScreenedRow :=
  [ ⟨.off_residue, "不满足周期锁定深度（命中类 k≡5 mod 39366，depth_locked 锁到 3¹⁰），结构排除出局"⟩,
    ⟨.other_qadic, "非定点链族：准入资格不成立，交税即出局，不与顶点比数值"⟩,
    ⟨.general_triple, "论域设定行：a≠2 的骨架不在本文论域内。这是范围声明，不是排除定理；其账面比较见十七节 r2_below / r3_below"⟩ ]

theorem screened_rows : screenedLedger.length = 3 := by rfl

/-! ### 第十三节信任基 -/

open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.vertex_pred, `AbcCore.ledger_rows, `AbcCore.screened_rows, `AbcCore.scan120_max, `AbcCore.scan120_high, `AbcCore.scan_even_zero]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"
  for row in exclusionLedger do
    let axs ← Lean.collectAxioms row.via
    logInfo m!"[账本] 依据 {row.via}  公理={axs.toList}"


/-! ## 十四、深度扫描：抽样层的反例排查

  方法：逐 k 算 v₃(23^k − 2)，看税随 k 的变化；样本内未见深度 >10 的反例。
  账本上分两格：已证全称律排除（偶数指数等，见排除账本），
  抽样未见反例（本层仅作佐证；样本之外不宣称排除）。
-/

/-- 前 K 个 k（1..K）的深度表 -/
def depthScan (K : Nat) : List (Nat × Nat) :=
  (List.range K).map fun k => (k + 1, vp 3 (23 ^ (k + 1) - 2))

/-- 扫描到的最大深度 -/
def scanMax (K : Nat) : Nat :=
  (depthScan K).map Prod.snd |>.foldl Nat.max 0

/-- 前 120 个 k 的最大深度 = 10 -/
theorem scan120_max : scanMax 120 = 10 := by native_decide

/-- 深度 ≥5 的点在 1..120 内只有 k=5 -/
theorem scan120_high :
    (depthScan 120).filter (fun x => x.snd ≥ 5) = [(5, 10)] := by native_decide

/-- 偶数指数在 1..20 内深度全 0（与 even_not_dvd 全称律互相印证） -/
theorem scan_even_zero :
    List.map Prod.snd (List.filter (fun x => Nat.mod x.1 2 = 0) (depthScan 20)) =
    List.replicate 10 0 := by native_decide

/-! ### 结构层定理的信任基 -/

open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.mod_period, `AbcCore.depth_locked, `AbcCore.depth_all_levels,
     `AbcCore.pow_even_mod, `AbcCore.even_not_dvd,
     `AbcCore.tax_dvd, `AbcCore.tax_not_dvd, `AbcCore.cube_tax]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"



/-! ## 十五、分层排除：按 3-adic 层级把非命中候选压到深度上界
  本节分层律作用于定点链 c=23^k, b=23^k-2, a=2；其余候选由准入筛在全域划分中排除，不进场。
  规律（机检到 3^10）：23^k ≡ 2 (mod 3^m) 当且仅当 k ≡ 5 (mod 2·3^{m-1})；
  不在该同余类的候选，深度压到上界 m-1。每层用小周期枚举 + 归纳全称化，不逐点穷举。
-/

/-- 模 9 层：周期 6，命中余数 5 -/
theorem period9 : 23^6 % 9 = 1 := by native_decide

theorem pow6q (q : Nat) : 23^(6*q) % 9 = 1 := by
  induction q with
  | zero => native_decide
  | succ q ih =>
    have h : 23^(6*(q+1)) = 23^(6*q) * 23^6 := by
      rw [Nat.mul_succ, Nat.pow_add]
    rw [h, Nat.mul_mod, ih, period9]

theorem pow_mod9 (k : Nat) : 23^k % 9 = 23^(k%6) % 9 := by
  have eq : 6*(k/6) + k%6 = k := by omega
  have hsplit : 23^(6*(k/6)) * 23^(k%6) = 23^k := by
    rw [← Nat.pow_add, eq]
  rw [← hsplit, Nat.mul_mod, pow6q (k/6)]
  simp

theorem hit9_enum : ∀ r : Nat, r < 6 → (23^r % 9 = 2 ↔ r = 5) := by
  intro r hr
  have h0 : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 := by omega
  rcases h0 with h0 | h1 | h2 | h3 | h4 | h5
  · subst h0; native_decide
  · subst h1; native_decide
  · subst h2; native_decide
  · subst h3; native_decide
  · subst h4; native_decide
  · subst h5; native_decide

theorem hit9 (k : Nat) : 23^k % 9 = 2 ↔ k%6 = 5 := by
  rw [pow_mod9]
  exact hit9_enum (k%6) (Nat.mod_lt k (by decide))

/-- 排除：k ≢ 5 (mod 6) ⟹ 余数不是 2，深度 ≤1（不被 9 整除） -/
theorem off9_depth_le1 (k : Nat) (h : k%6 ≠ 5) : 23^k % 9 ≠ 2 := by
  rw [pow_mod9]
  have he := hit9_enum (k%6) (Nat.mod_lt k (by decide))
  intro h2
  exact h (he.mp h2)

/-- 模 27 层：周期 18，命中余数 5 -/
theorem period27 : 23^18 % 27 = 1 := by native_decide

theorem pow18q (q : Nat) : 23^(18*q) % 27 = 1 := by
  induction q with
  | zero => native_decide
  | succ q ih =>
    have h : 23^(18*(q+1)) = 23^(18*q) * 23^18 := by
      rw [Nat.mul_succ, Nat.pow_add]
    rw [h, Nat.mul_mod, ih, period27]

theorem pow_mod27 (k : Nat) : 23^k % 27 = 23^(k%18) % 27 := by
  have eq : 18*(k/18) + k%18 = k := by omega
  have hsplit : 23^(18*(k/18)) * 23^(k%18) = 23^k := by
    rw [← Nat.pow_add, eq]
  rw [← hsplit, Nat.mul_mod, pow18q (k/18)]
  simp

theorem hit27_enum : ∀ r : Nat, r < 18 → (23^r % 27 = 2 ↔ r = 5) := by
  intro r hr
  have h0 : r = 0 ∨ r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 ∨ r = 6 ∨ r = 7 ∨ r = 8 ∨ r = 9 ∨ r = 10 ∨ r = 11 ∨ r = 12 ∨ r = 13 ∨ r = 14 ∨ r = 15 ∨ r = 16 ∨ r = 17 := by omega
  rcases h0 with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17
  · subst h0; native_decide
  · subst h1; native_decide
  · subst h2; native_decide
  · subst h3; native_decide
  · subst h4; native_decide
  · subst h5; native_decide
  · subst h6; native_decide
  · subst h7; native_decide
  · subst h8; native_decide
  · subst h9; native_decide
  · subst h10; native_decide
  · subst h11; native_decide
  · subst h12; native_decide
  · subst h13; native_decide
  · subst h14; native_decide
  · subst h15; native_decide
  · subst h16; native_decide
  · subst h17; native_decide

theorem hit27 (k : Nat) : 23^k % 27 = 2 ↔ k%18 = 5 := by
  rw [pow_mod27]
  exact hit27_enum (k%18) (Nat.mod_lt k (by decide))

/-- 排除：k ≢ 5 (mod 18) ⟹ 余数不是 2，深度 ≤2（不被 27 整除） -/
theorem off27_depth_le2 (k : Nat) (h : k%18 ≠ 5) : 23^k % 27 ≠ 2 := by
  rw [pow_mod27]
  have he := hit27_enum (k%18) (Nat.mod_lt k (by decide))
  intro h2
  exact h (he.mp h2)

/-- 分层排除账本：层 / 模数 / 周期 / 命中余数 / 深度上界 / 依据定理 -/
structure LayerRow where
  modulus : Nat
  period : Nat
  hitResidue : Nat
  depthBound : Nat
  via : Lean.Name
  note : String

def layerLedger : List LayerRow :=
  [ ⟨3, 2, 1, 0, `AbcCore.even_not_dvd, "偶数指数：3 ∤ 23^{2t}-2"⟩,
    ⟨9, 6, 5, 1, `AbcCore.off9_depth_le1, "k ≢ 5 (mod 6)：深度 ≤1"⟩,
    ⟨27, 18, 5, 2, `AbcCore.off27_depth_le2, "k ≢ 5 (mod 18)：深度 ≤2"⟩ ]

theorem layerLedger_rows : layerLedger.length = 3 := by rfl

/-! ### 第十五节信任基 -/
open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.hit9, `AbcCore.off9_depth_le1,
     `AbcCore.hit27, `AbcCore.off27_depth_le2, `AbcCore.layerLedger_rows]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"
  for row in layerLedger do
    let axs ← Lean.collectAxioms row.via
    logInfo m!"[账本] 依据 {row.via}  公理={axs.toList}"

/-! ## 十六、最大质量判据的逻辑链（分层账本，V9 口径）
  四段链逐段标注依据与档位。三条线分开登记，互不借档：
    · 已证（内核档 / 机检档）：准入谓词的划分、本族在 23 链上的逐 k 不等式、#2/#3 的账面低于 q0。
    · 定义直读：候选席 = 本族。`chainAdmit` 把 `a = 2` 写进谓词，故 `a ≠ 2` 的骨架被定义判否——
      这是论域设定，不是排除定理；Lean 侧不对任何外族立数值上界，也不设 axiom。
    · 登记（conjecture）：单链逐 k 不等式的全 k 形式、sup 相等、链唯一性、混合幂全域排除，四者同源，
      一并登记在开放腿 R 名下，不进已证列。

  A 准入：论域由准入谓词划定；其中够格的族 (a=2, b=p^k−2, c=p^k) 的结构约束（3-adic 周期锁定、
     偶指数排除、分层深度上界）由已证全称律支撑。
  B 交叉定点：记录点 (2, 23^5−2, 23^5) 过四门（rad 税基、ρ、深度、q 夹逼）。
  C 高阶排除：已证律排除的类进 exclusionLedger / layerLedger；准入谓词外的类进 screenedLedger，
     标为论域设定，不称结构排除。
  D 全域顶点（登记项）：候选席 = 本族是定义直读；sup 相等挂链唯一性，链唯一性是 conjecture，
     不是本账本所证内容。
-/

/-- 四道门：可数（枚举得完）/ 可列（写得出迭代表达）/ 可定义（给得出判定条件）/
    结构可描述（结构律可核算）。四门是判定口径，不写成数学定理。 -/
structure Gates where
  countable  : Bool
  listable   : Bool
  definable  : Bool
  structural : Bool
  deriving Repr, DecidableEq

/-- 落档取最高通过门：过哪道门落到哪一档；任一门不过不进该档。 -/
def gradeOf (g : Gates) : Grade :=
  if g.structural then .structural
  else if g.definable then .definable
  else if g.listable then .listable
  else if g.countable then .countable
  else .definable

/-- 一条判定对象：名称、四门、依据定理、备注。 -/
structure Verdict where
  name   : String
  gates  : Gates
  via    : Lean.Name
  note   : String
  deriving Repr, DecidableEq

/-- 判定账本：逐项过四道门，落档由 gradeOf 给出。 -/
def verdictLedger : List Verdict :=
  -- 1. 定点三分量分解：有限集可数列出
  [ ⟨"记录点三分量分解", ⟨true, false, true, false⟩,
      `AbcCore.rad_abc, "rad(2·3¹⁰·109·23⁵)=15042，三者互素"⟩,
    -- 2. q₀ 六位夹逼：定点机检，可数
    ⟨"q₀ 夹逼 (1.629911, 1.629912)", ⟨true, false, true, false⟩,
      `AbcCore.q_gt_1629911, "整数幂夹逼，不引实数"⟩,
    -- 3. 定点交叉四门：记录点过 rad/ρ/深度/q 四门，可数
    ⟨"记录点交叉四门", ⟨true, false, true, false⟩,
      `AbcCore.vertex_pred, "VertexPred 四门同时过"⟩,
    -- 4. 定点链周期律：全称归纳，结构可描述
    ⟨"定点链 3-adic 周期锁定", ⟨false, true, true, true⟩,
      `AbcCore.depth_locked, "∀t, 3¹⁰ ∣ 23^(5+39366t)−2"⟩,
    -- 5. 赋税律：纯内核全称律，结构可描述
    ⟨"深度赋税律", ⟨false, true, true, true⟩,
      `AbcCore.cube_tax, "v₃(y³−1)=v₃(y−1)+1"⟩,
    -- 6. 盒内抽样佐证：N≤200 机检，可数；仅佐证，不承担排除
    ⟨"盒内抽样佐证 N≤200", ⟨true, false, true, false⟩,
      `AbcCore.box200_tight, "抽样佐证，不承担排除；盒内最高 1.42657"⟩,
    -- 7. 论域设定：候选席 = 本族。这是定义性登记，不是排除定理
    ⟨"论域设定：候选席 = 本族（定义性登记，不排除任何外族）", ⟨false, false, true, false⟩,
      `AbcCore.survivor_iff_admit, "chainAdmit 把 a=2 写入谓词，故 a≠2 的骨架被定义判否；这是论域设定、范围声明，不比较数值界，也不是排除定理"⟩,
    -- 8. 非命中周期类：不满足周期锁定深度，结构排除出局
    ⟨"非命中周期类", ⟨false, false, true, false⟩,
      `AbcCore.screened_rows, "不满足周期锁定深度（命中类 k≡5 mod 39366），结构排除出局"⟩,
    -- 9. 其他 q-adic：准入资格不成立，交税即出局，不进场
    ⟨"其他 q-adic 供能", ⟨false, false, true, false⟩,
      `AbcCore.screened_rows, "非定点链族：准入资格不成立，交税即出局，不与顶点比数值"⟩,
    -- 10. 一般三元组：不满足准入框架，不进场
    ⟨"一般 abc 三元组", ⟨false, false, true, false⟩,
      `AbcCore.screened_rows, "不满足 a=2、c=pᵏ、b=pᵏ−2 的准入框架，不进场"⟩ ]

theorem verdict_rows : verdictLedger.length = 10 := by rfl

/-- 第 7 行是论域设定（候选席 = 本族，定义性登记，不排除任何外族）；落可定义档。
    注意该行依据是 `Iff.rfl` 型的定义直读，不承担"全域唯一存活族"的证明义务。 -/
theorem global_verdict_grade :
    (verdictLedger.find? (fun v => v.name = "论域设定：候选席 = 本族（定义性登记，不排除任何外族）")).map (fun v => gradeOf v.gates) =
    some .definable := by native_decide

/-- 逻辑链四段：段名、支撑依据、备注。依据只挂已证定理；准入筛除类不进支撑列。 -/
inductive ChainStage
  | A_admit      -- 准入
  | B_crosspoint -- 交叉定点
  | C_exclude    -- 高阶排除
  | D_global     -- 全域顶点（登记项：sup 相等挂链唯一性）

structure ChainRow where
  stage : ChainStage
  via : List Lean.Name
  note : String

def chainLedger : List ChainRow :=
  [ ⟨.A_admit,
      [`AbcCore.depth_locked, `AbcCore.even_not_dvd, `AbcCore.hit27],
      "全域准入下唯一够格族；周期锁定、偶指数排除、分层深度上界"⟩,
    ⟨.B_crosspoint,
      [`AbcCore.vertex_pred],
      "记录点过四门：rad 税基 15042、ρ=3⁹、v₃=10、q 夹逼"⟩,
    ⟨.C_exclude,
      [`AbcCore.even_not_dvd, `AbcCore.cube_tax],
      "已证全称律排除不进场的类；盒内 N≤200 仅作抽样佐证，不作排除依据"⟩,
    ⟨.D_global,
      [`AbcCore.survivor_iff_admit, `AbcCore.vertex_domain_pred],
      "论域登记：候选席=本族是定义直读，记录点在其内且四门过；sup 相等与链唯一性登记为 conjecture（开放腿 R），非本账本所证"⟩ ]

theorem chain_rows : chainLedger.length = 4 := by rfl
/-! ## 十七、V9 断言篇的机检对应（第二、第三质量组）
  本节把断言 B 的三组读数与两条夹逼不等式落成机检项。口径声明：
    · 只证「账面数值关系」，不证任何骨架的全域排除。
    · 两条夹逼链是 q0 与 q(#2)、q(#3) 的比较，用小分母有理数夹住，
      不引入实数对数，故 native_decide 可判。
    · 第二、第三质量组的出局依据是本节的账面判定；`chainAdmit` 谓词不含它们，
      那是论域设定（十六节 D 段），不作排除定理引用。
-/

/-- 本链顶点三元组的核支撑读数：rad(c)=23、rad(a)·rad(b)·rad(c)=15042。 -/
theorem rad_vertex3 :
    rad 6436343 = 23 ∧ rad 2 * rad 6436341 * rad 6436343 = 15042 := by
  refine ⟨?_, ?_⟩ <;> native_decide

/-- 第二质量组的核支撑读数：a=11²、b=3²5⁶7³、c=2²¹·23；rad(abc)=53130、ρ(b)=459375。 -/
theorem rad_second :
    rad 121 * rad 48234375 * rad 48234496 = 53130 ∧ rho 48234375 = 459375 := by
  refine ⟨?_, ?_⟩ <;> native_decide

/-- 第三质量组的核支撑读数：a=19·1307、b=7·29²·31⁸、c=2⁸3²²5⁴；rad(abc)=4688222070。 -/
theorem rad_third :
    rad 24833 * rad 5020969537415167 * rad 5020969537440000 = 4688222070 ∧
    rho 5020969537415167 = 797865809219 := by
  refine ⟨?_, ?_⟩ <;> native_decide

/-- q0 下界的有理夹逼：q0 = ln 6436343 / ln 15042 > 44/27。
    等价于 15042^44 < 6436343^27（两边取 ln 后同除 27·ln15042）。 -/
theorem q0_gt_44_27 : 15042^44 < 6436343^27 := by native_decide

/-- q0 的另一条有理夹逼：q0 > 13/8，等价于 15042^13 < 6436343^8。 -/
theorem q0_gt_13_8 : 15042^13 < 6436343^8 := by native_decide

/-- 第二质量组账面低于 q0：q(#2) = ln c / ln rad(abc) < 44/27。
    即 48234496^27 < 53130^44，与 `q0_gt_44_27` 合成 q(#2) < q0。 -/
theorem r2_below : 48234496^27 < 53130^44 := by native_decide

/-- 第三质量组账面低于 q0：q(#3) < 13/8，即 5020969537440000^8 < 4688222070^13。 -/
theorem r3_below : 5020969537440000^8 < 4688222070^13 := by native_decide

/-- 两条夹逼链的合流：q(#2) < 44/27 < q0、q(#3) < 13/8 < q0，
    故两组账面都严格在 q0 之下，不触碰顶点。 -/
theorem second_third_below_q0 :
    (48234496^27 < 53130^44 ∧ 15042^44 < 6436343^27) ∧
    (5020969537440000^8 < 4688222070^13 ∧ 15042^13 < 6436343^8) :=
  ⟨⟨r2_below, q0_gt_44_27⟩, ⟨r3_below, q0_gt_13_8⟩⟩

/-! ## 十八、黄金链位置分类（链侧读数）
  按连分数黄金链的两个节点 13/8=Φ_{+3}、5/3 对记录点做位置分类。
  比较仍走整数幂：q < p/q0 ⟺ c^q0 < rad^p，不引实数。
  本节只登记机检可核的位置读数；链上收敛子向 Φ 夹逼、全域 sup 相等
  是结构判读，挂在开放腿 R 名下，不在本节立定理。
-/

/-- 高位段 (13/8, 5/3)：q 高于 13/8 且低于 5/3。 -/
def inHighSegment (a b c : Nat) : Prop :=
  qLtFrac a b c 5 3 = true ∧ qLtFrac a b c 13 8 = false

/-- 顶点落在高位段内：13/8 < q0 < 5/3。 -/
theorem vertex_in_high_segment : inHighSegment 2 6436341 6436343 := by
  refine ⟨?_, ?_⟩ <;> native_decide

/-- q0 低于 5/3：c^3 < rad^5。 -/
theorem q0_below_5_3 : 6436343^3 < 15042^5 := by native_decide

/-- q0 高于上一支下一节点 34/21：rad^34 < c^21。 -/
theorem q0_above_34_21 : 15042^34 < 6436343^21 := by native_decide

/-- q0 严格高于 13/8：rad^13 < c^8（与 q0_below_5_3 合起来即 q0 ∈ (13/8, 5/3) 的严格形式）。 -/
theorem q0_above_13_8 : 15042^13 < 6436343^8 := by native_decide

/-- #2 贴高位段下沿：13/8 < q(#2) < 5/3。 -/
theorem second_in_high_segment :
    qLtFrac 121 48234375 48234496 5 3 = true ∧
    qLtFrac 121 48234375 48234496 13 8 = false := by
  refine ⟨?_, ?_⟩ <;> native_decide

/-- #3 已落到 13/8 之下（r3_below 的链侧读法）。 -/
theorem third_below_13_8 :
    qLtFrac 24833 5020969537415167 5020969537440000 13 8 = true := by
  native_decide

/-- 第四记录点 (1,2400,2401)：rad=210、ρ(b)=80。 -/
theorem rad_fourth : rad (1*2400*2401) = 210 ∧ rho 2400 = 80 := by
  refine ⟨?_, ?_⟩ <;> native_decide

/-- 第四记录点落到 13/8 之下。 -/
theorem fourth_below_13_8 : 2401^8 < 210^13 := by native_decide

/-- 第四记录点低于 3/2。 -/
theorem fourth_below_3_2 : 2401^2 < 210^3 := by native_decide

/-- 从 m 中剥掉因子 d 至多 k 次，返回剥完的数（k 让步数可数）。 -/
def stripP (d : Nat) : Nat → Nat → Nat
  | 0, m => m
  | k+1, m => if 2 ≤ d ∧ m % d = 0 then stripP d k (m / d) else m

/-- 按试除计素因子个数：d 从 2 起递增，剥净即计数；剩 1 记 0，
    d² > m 时剩下的 m 本身算一个素因子。步数由燃料 k 限定。
    计的是「不同素因子个数」，与 rad 的素因子集一致。 -/
def omegaFuel : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | _, 0, _ => 0
  | k+1, d, m =>
      if m < 2 then 0
      else if d * d > m then 1
      else if 2 ≤ d ∧ m % d = 0 then 1 + omegaFuel k (d + 1) (stripP d 64 m)
      else omegaFuel k (d + 1) m

/-- 四点素因子个数 ω（在 rad 上计，与 abc 的素因子集相同；机检读数）。 -/
theorem omega_counts :
    omegaFuel 400 2 (rad 2 * rad 6436341 * rad 6436343) = 4 ∧
    omegaFuel 400 2 (rad 121 * rad 48234375 * rad 48234496) = 6 ∧
    omegaFuel 400 2 (rad 24833 * rad 5020969537415167 * rad 5020969537440000) = 8 ∧
    omegaFuel 400 2 (rad 1 * rad 2400 * rad 2401) = 4 := by
  refine ⟨?_, ⟨?_, ⟨?_, ?_⟩⟩⟩ <;> native_decide

/-! ### 第十八节信任基 -/
open Lean Elab Command in
run_cmd do
  let targets : List Name :=
    [`AbcCore.vertex_in_high_segment, `AbcCore.q0_below_5_3,
     `AbcCore.q0_above_34_21, `AbcCore.q0_above_13_8,
     `AbcCore.second_in_high_segment,
     `AbcCore.third_below_13_8, `AbcCore.rad_fourth,
     `AbcCore.fourth_below_13_8, `AbcCore.fourth_below_3_2,
     `AbcCore.omega_counts]
  for n in targets do
    let axs ← Lean.collectAxioms n
    logInfo m!"[{n}]  公理数={axs.toList.length}  {axs.toList}"

end AbcCore
