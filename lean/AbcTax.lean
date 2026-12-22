/-
  abc 篇（V8）· 税引理层 AbcTax
  ============================================================
  主账本 AbcCore.lean 只 import Lean，保持内核纯净，不动它。
  本文件把「税结构」那一层引理接到 Mathlib 上补齐：

    T1  radSet n = n.primeFactors.prod id          桥：列表积 = Finset 积
    T2  radSet n ∣ n                                税基整除账面（回本线的前提）
    T3  互素时 radSet (a·b) = radSet a · radSet b    rad 互素乘性（原缺口一）
    T4  ρ(n) := n / radSet n，互素时 ρ(a·b) = ρ a · ρ b   ρ 乘性（原缺口二）

  口径：
  · radSet 是「集合定义」的 rad，走结构层；旧 rad（试除 radLoop）原样保留，
    两者在记录顶点上数值一致，由文末机检绑定。
  · 互素性只在「素因子集合可拆成不交并」这一处用到（rad 本身不是无条件乘性的：
    rad(4·4)=2≠4）。ρ 的乘性由 rad 乘性 + 税基整除账面两步给出。
-/
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.List.Nodup
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import AbcCore

set_option trustEvalAsAxioms true

namespace AbcCore

open scoped BigOperators

/-! ## T0 账本 IsPrime 与 Mathlib Nat.Prime 同义 -/

theorem isPrime_iff_natPrime {p : Nat} : IsPrime p ↔ Nat.Prime p :=
  (Nat.prime_def_lt (p := p)).symm

/-! ## T1 primesOf 无重复、其 Finset 视图 = primeFactors -/

theorem primesOf_nodup (n : Nat) : (primesOf n).Nodup :=
  List.Nodup.filter _ (List.nodup_range (n := n + 1))

theorem primesOf_toFinset {n : Nat} (hn : 1 ≤ n) : (primesOf n).toFinset = n.primeFactors := by
  ext p
  rw [List.mem_toFinset, mem_primesOf, Nat.mem_primeFactors]
  constructor
  · rintro ⟨hp, hd, _⟩
    exact ⟨isPrime_iff_natPrime.mp hp, hd, by omega⟩
  · rintro ⟨hp, hd, _⟩
    exact ⟨isPrime_iff_natPrime.mpr hp, hd, Nat.le_of_dvd (by omega) hd⟩

theorem listProd_eq_prod (l : List Nat) : listProd l = l.prod := by
  induction l with
  | nil => simp [listProd]
  | cons x t ih => simp [listProd, ih]

/-- radSet 的 Finset 视图：它就是 n 的素因子之积。 -/
theorem radSet_eq {n : Nat} (hn : 1 ≤ n) : radSet n = n.primeFactors.prod id := by
  have h1 : radSet n = (primesOf n).prod := by
    rw [radSet, listProd_eq_prod]
  have h2 : (primesOf n).prod = ((primesOf n).toFinset).prod id := by
    rw [List.prod_toFinset (id : Nat → Nat) (primesOf_nodup n), List.map_id]
  rw [h1, h2, primesOf_toFinset hn]

/-! ## T2 税基整除账面：radSet n ∣ n -/

theorem radSet_dvd {n : Nat} (hn : 1 ≤ n) : radSet n ∣ n := by
  have hn0 : n ≠ 0 := by omega
  have hP : ∀ p ∈ n.primeFactors, Nat.Prime p := fun p hp => (Nat.mem_primeFactors.mp hp).1
  have hne0 : ∀ p ∈ n.primeFactors, id p ≠ 0 := by
    intro p hp
    have h2 := (hP p hp).two_le
    show p ≠ 0
    omega
  have hfac : (radSet n).factorization = ∑ p ∈ n.primeFactors, Finsupp.single p 1 := by
    rw [radSet_eq hn, Nat.factorization_prod hne0]
    exact Finset.sum_congr rfl (fun p hp => (hP p hp).factorization)
  have hrad0 : radSet n ≠ 0 := by
    rw [radSet_eq hn, Finset.prod_ne_zero_iff]
    exact hne0
  refine (Nat.factorization_le_iff_dvd hrad0 hn0).mp ?_
  rw [Finsupp.le_def]
  intro q
  rw [hfac]
  have hval : (∑ p ∈ n.primeFactors, (Finsupp.single p 1 : Nat →₀ Nat)) q
      = if q ∈ n.primeFactors then 1 else 0 := by
    simp [Finsupp.single_apply]
  rw [hval]
  split_ifs with hq
  · have hdvd : q ∣ n := (Nat.mem_primeFactors.mp hq).2.1
    have hfacq : n.factorization q ≠ 0 := by
      intro h0
      rw [Nat.factorization_eq_zero_iff] at h0
      rcases h0 with h1 | h2 | h3
      · exact h1 (hP q hq)
      · exact h2 hdvd
      · exact hn0 h3
    omega
  · omega

/-! ## T3 rad 互素乘性（原缺口一） -/

theorem primeFactors_disjoint_of_coprime {a b : Nat} (h : Nat.Coprime a b) :
    Disjoint a.primeFactors b.primeFactors := by
  rw [Finset.disjoint_left]
  intro p hpa hpb
  have hp : Nat.Prime p := (Nat.mem_primeFactors.mp hpa).1
  have hpa' : p ∣ a := (Nat.mem_primeFactors.mp hpa).2.1
  have hpb' : p ∣ b := (Nat.mem_primeFactors.mp hpb).2.1
  have hg : p ∣ a.gcd b := Nat.dvd_gcd hpa' hpb'
  have hone : a.gcd b = 1 := Nat.coprime_iff_gcd_eq_one.mp h
  rw [hone] at hg
  have h1 : p = 1 := Nat.eq_one_of_dvd_one hg
  have h2 := hp.two_le
  omega

theorem radSet_mul {a b : Nat} (ha : 1 ≤ a) (hb : 1 ≤ b) (h : Nat.Coprime a b) :
    radSet (a * b) = radSet a * radSet b := by
  have ha0 : a ≠ 0 := by omega
  have hb0 : b ≠ 0 := by omega
  have hab : 1 ≤ a * b := by
    have := Nat.mul_pos (show 0 < a by omega) (show 0 < b by omega)
    omega
  rw [radSet_eq hab, radSet_eq ha, radSet_eq hb, Nat.primeFactors_mul ha0 hb0]
  exact Finset.prod_union (primeFactors_disjoint_of_coprime h)

/-! ## T4 ρ 互素乘性（原缺口二） -/

/-- 税后回本倍数：ρ(n) = n / rad(n)。 -/
def rhoSet (n : Nat) : Nat := n / radSet n

theorem rhoSet_mul {a b : Nat} (ha : 1 ≤ a) (hb : 1 ≤ b) (h : Nat.Coprime a b) :
    rhoSet (a * b) = rhoSet a * rhoSet b := by
  have hab : 1 ≤ a * b := by
    have := Nat.mul_pos (show 0 < a by omega) (show 0 < b by omega)
    omega
  rw [rhoSet, rhoSet, rhoSet, radSet_mul ha hb h]
  exact (Nat.div_mul_div_comm (radSet_dvd ha) (radSet_dvd hb)).symm

/-! ## T5 与记录顶点对齐（机检绑定，信任编译器档）
  注：radSet 的原始定义是 range 过滤 + 试除判定，直接机检大数会退化到 O(n²)；
  以下一律先经 T1 桥到 primeFactors（试除到 √n），再机检，故可秒级完成。
-/

theorem radSet_vertexB : radSet (23 ^ 5 - 2) = 327 := by
  rw [radSet_eq (by decide : 1 ≤ 23 ^ 5 - 2)]
  native_decide

theorem rhoSet_vertexB : rhoSet (23 ^ 5 - 2) = 19683 := by
  rw [rhoSet, radSet_vertexB]
  native_decide

/-- 集合定义 radSet 与试除定义 rad 在顶点 b 上数值一致。 -/
theorem radSet_eq_rad_vertexB : radSet (23 ^ 5 - 2) = rad (23 ^ 5 - 2) := by
  rw [radSet_vertexB]
  native_decide

/-- 两个 ρ 定义在顶点 b 上数值一致。 -/
theorem rhoSet_eq_rho_vertexB : rhoSet (23 ^ 5 - 2) = rho (23 ^ 5 - 2) := by
  rw [rhoSet, rho, radSet_eq_rad_vertexB]

/-- 纯税位：a=2 只有一次幂、交满税，ρ 不涨。 -/
theorem rhoSet_vertex_split : rhoSet (2 * (23 ^ 5 - 2)) = 19683 := by
  have hc : Nat.Coprime 2 (23 ^ 5 - 2) := by native_decide
  rw [rhoSet_mul (by omega) (by omega) hc, rhoSet_vertexB]
  native_decide

/-- 同一位上 rad 恰为 2·327：rad 是乘性的，ρ 被纯税压住。 -/
theorem radSet_vertex_split : radSet (2 * (23 ^ 5 - 2)) = 654 := by
  have hc : Nat.Coprime 2 (23 ^ 5 - 2) := by native_decide
  rw [radSet_mul (by omega) (by omega) hc, radSet_vertexB]
  native_decide

/-! ## T6 折叠深度可加律：depth_p(a·b) = depth_p a + depth_p b
  乘法是折叠，赋税深度按层相加——乘积到和的结构映射，不是逐点试除。
  深度直接定义在 factorization 上（乘层折叠、加层计元），不在账本里重造循环；
  与账本试除口径 `vp` 的关系，只在记录顶点上作机检绑定。
-/

/-- 深度：depthOf p n = n 中 p 的指数（经 factorization）。 -/
def depthOf (p n : Nat) : Nat := n.factorization p

theorem depthOf_mul {p a b : Nat} (ha : a ≠ 0) (hb : b ≠ 0) :
    depthOf p (a * b) = depthOf p a + depthOf p b := by
  rw [depthOf, depthOf, depthOf, Nat.factorization_mul ha hb]
  rfl

theorem depthOf_pow (p a k : Nat) :
    depthOf p (a ^ k) = k * depthOf p a := by
  rw [depthOf, depthOf, Nat.factorization_pow]
  simp

/-- 折叠两次的显式形态：三臂相乘，深度按层相加。 -/
theorem depthOf_mul_mul {p a b c : Nat} (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0) :
    depthOf p (a * b * c) = depthOf p a + depthOf p b + depthOf p c := by
  rw [depthOf_mul (Nat.mul_ne_zero ha hb) hc, depthOf_mul ha hb]

theorem depthOf_3 : depthOf 3 3 = 1 := by
  rw [depthOf]
  native_decide

theorem depthOf_3_pow (k : Nat) : depthOf 3 (3 ^ k) = k := by
  rw [depthOf_pow, depthOf_3, Nat.mul_one]

theorem depthOf_109 : depthOf 3 109 = 0 := by
  rw [depthOf]
  native_decide

theorem depthOf_vertex3 : depthOf 3 (23 ^ 5 - 2) = 10 := by
  rw [depthOf]
  native_decide

/-- 与账本试除口径 `vp` 在记录顶点上数值一致（机检）。 -/
theorem depthOf_eq_vp_vertex3 : depthOf 3 (23 ^ 5 - 2) = vp 3 (23 ^ 5 - 2) := by
  rw [depthOf_vertex3, v3_depth]

/-- 在顶点这一折上：深度只按乘层相加，109 这一臂零深度、不收 3-税。 -/
theorem depthOf_vertex_fold :
    depthOf 3 (3 ^ 10 * 109) = depthOf 3 (3 ^ 10) + depthOf 3 109 :=
  depthOf_mul (by decide : (3 : Nat) ^ 10 ≠ 0) (by decide : (109 : Nat) ≠ 0)

/-- 合成：10 层深度全部由折叠累加而来。 -/
theorem depthOf_vertex_compose : depthOf 3 (3 ^ 10 * 109) = 10 := by
  rw [depthOf_vertex_fold, depthOf_3_pow, depthOf_109, Nat.add_zero]

/-! ## 信任基 -/

#print axioms radSet_dvd
#print axioms radSet_mul
#print axioms rhoSet_mul
#print axioms depthOf_mul