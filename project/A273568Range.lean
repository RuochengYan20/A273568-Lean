import A273568Data
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Zify
import Mathlib.Tactic.NormNum

namespace Sun273568

def Direct (n : ℕ) : Prop :=
  ∃ (m y z d : ℕ) (s : ℤ), s = (m : ℤ)^3 - y + 2*z ∧ 0 ≤ s+d ∧
    (n : ℤ) = 2*s^2 + (y : ℤ)^2 + (z : ℤ)^2 + 2*(d : ℤ)^2


theorem direct_sixteen (a m y z d : ℕ) (s : ℤ)
    (hs : s = 2*(m : ℤ)^3 - y + 2*z) (hx : 0 ≤ s+d)
    (ha : (a : ℤ) = 2*s^2 + (y : ℤ)^2 + (z : ℤ)^2 + 2*(d : ℤ)^2) :
    Direct (16*a) := by
  refine ⟨2*m,4*y,4*z,4*d,4*s,?_,?_,?_⟩
  · push_cast
    linear_combination 4*hs
  · omega
  · push_cast
    linear_combination 16*ha


def Extra (n : ℕ) : Prop :=
  ∃ a : ℕ, n = 16*a ∧
   (((a%240 = 2 ∨ a%240 = 194) ∧ a ≤ 142000000) ∨
    ((a%240 = 26 ∨ a%240 = 218) ∧ a ≤ 26000000) ∨ (a%240 = 234 ∧ a ≤ 6000000))

/- Explicit remaining obligations. None is declared as an axiom. -/
def DirectCoverage : Prop :=
  ∀ n : ℕ, ¬ 64 ∣ n → (n ≤ 36000000 ∨ Extra n) → Direct n


end Sun273568

namespace Sun273568.D

lemma low_bit (n i : ℕ) : (low n).testBit i = true ↔ i < n := by
  rw [low, Nat.one_shiftLeft, Nat.testBit_two_pow_sub_one, decide_eq_true_eq]

lemma radial_sound (a R j : ℕ) (ha : a < 3) (h : (radial a R).testBit j = true) :
    ∃ r : ℕ, r%3 = a ∧ j = r^2/3 := by
  induction R with
  | zero => simp [radial] at h
  | succ i ih =>
    rw [radial,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with h|h
    · exact ih h
    rw [Nat.one_shiftLeft,Nat.testBit_two_pow,decide_eq_true_eq] at h
    exact ⟨3*i+a,by omega,h.symm⟩

lemma clip (R n j : ℕ)
    (h : (getR R (n%3) &&& low (n^2/3+1)).testBit j = true) :
    ∃ r : ℕ, r%3 = n%3 ∧ j = r^2/3 ∧ r ≤ n := by
  rw [Nat.testBit_and,Bool.and_eq_true,low_bit] at h
  have hr : getR R (n%3) = radial (n%3) R := by
    unfold getR
    split
    · next e => rw [e]
    split
    · next e => rw [e]
    rw [show n%3 = 2 by omega]
  rw [hr] at h
  obtain ⟨r,e,rfl⟩ := radial_sound _ _ _ (by omega) h.1
  refine ⟨r,e,rfl,?_⟩
  by_contra! he
  have hb : r^2 < n^2+3 := by omega
  by_cases hh : n = 0
  · have : 3 ≤ r := by omega
    nlinarith
  · have h1 : 1 ≤ n := by omega
    have h2 : (n+1)^2 ≤ r^2 := Nat.pow_le_pow_left he _
    nlinarith

def Slice (t z b : ℕ) := ∃ y s : ℕ, s+y=t ∧ b = 2*s^2+y^2+z^2

lemma complete_square (t z y r : ℕ) (hy : y ≤ t)
    (hr : 3*y+r = 2*t ∨ 3*y = 2*t+r) :
    Slice t z (term t z + r^2/3) := by
  refine ⟨y,t-y,by omega,?_⟩
  let s := t-y
  have es : t = s+y := by dsimp [s]; omega
  have e : 3*(2*s^2+y^2+z^2) = 2*t^2+3*z^2+r^2 := by
    rcases hr with hr|hr
    · have h : r+y = 2*s := by omega
      rw [es]
      zify at h ⊢
      linear_combination -(r+2*s-y)*h
    · have h : r+2*s = y := by omega
      rw [es]
      zify at h ⊢
      linear_combination -(r+y-2*s)*h
  change term t z + r^2/3 = 2*s^2+y^2+z^2
  unfold term
  omega

theorem strip_sound (B R t z b : ℕ) (h : (strip B R t z).testBit b = true) :
    Slice t z b := by
  simp only [strip,Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨hu,hh⟩ := h
  rw [Nat.testBit_and,Bool.and_eq_true] at hh
  have hh' := hh.1
  rw [Nat.testBit_or,Bool.or_eq_true] at hh'
  rcases hh' with hn|hp
  · obtain ⟨r,hr,e,hle⟩ := clip R (2*t) _ hn
    rw [show b = term t z+r^2/3 by omega]
    exact complete_square t z ((2*t-r)/3) r (by omega) (.inl (by omega))
  · obtain ⟨r,hr,e,hle⟩ := clip R t _ hp
    rw [show b = term t z+r^2/3 by omega]
    exact complete_square t z ((2*t+r)/3) r (by omega) (.inr (by omega))

lemma rows_sound (B R m Z b : ℕ) (h : (rows B R m Z).testBit b = true) :
    ∃ z, Slice (m+2*z) z b := by
  induction Z with
  | zero => simp [rows] at h
  | succ z ih =>
    rw [rows,Nat.testBit_or,Bool.or_eq_true] at h
    exact h.elim ih (fun hz => ⟨z,strip_sound _ _ _ _ _ hz⟩)

lemma make_sound (B R Z K M b : ℕ) (h : (make B R Z K M).testBit b = true) :
    ∃ m z, Slice (K*m^3+2*z) z b := by
  induction M with
  | zero => simp [make] at h
  | succ m ih =>
    rw [make,Nat.testBit_or,Bool.or_eq_true] at h
    exact h.elim ih (fun hm => ⟨m,rows_sound _ _ _ _ _ hm⟩)

lemma unshift (a i b : ℕ) (h : (a <<< i).testBit b = true) :
    ∃ j, a.testBit j = true ∧ b = i+j := by
  rw [Nat.testBit_shiftLeft,Bool.and_eq_true,decide_eq_true_eq] at h
  exact ⟨b-i,h.2,by omega⟩

lemma tree_sound (a k i n : ℕ) (h : (tree a k i).testBit n = true) :
    ∃ b d : ℕ, a.testBit b = true ∧ n+2*i^2 = b+2*d^2 := by
  induction k generalizing i n with
  | zero => exact ⟨n,i,h,rfl⟩
  | succ k ih =>
    simp only [tree,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with h|h
    · exact ih i n h
    obtain ⟨j,hj,e⟩ := unshift _ _ _ h
    obtain ⟨b,d,hb,he⟩ := ih (i+2^k) j hj
    have le : i^2 ≤ (i+2^k)^2 := Nat.pow_le_pow_left (Nat.le_add_right _ _) _
    exact ⟨b,d,hb,by omega⟩

lemma apply_mask (a b n : ℕ) (e : a &&& b = b) (h : b.testBit n = true) :
    a.testBit n = true := by
  have hh : (a &&& b).testBit n = true := by rw [e,h]
  rw [Nat.testBit_and,h,Bool.and_true] at hh
  exact hh

lemma tile_complete (p b k n : ℕ) (hn : n < p*2^k)
    (hb : b.testBit (n%p) = true) : (tile p b k).testBit n = true := by
  induction k generalizing n with
  | zero =>
    rw [pow_zero,mul_one] at hn
    rwa [Nat.mod_eq_of_lt hn] at hb
  | succ k ih =>
    simp only [tile,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_shiftLeft,
      Bool.and_eq_true,decide_eq_true_eq]
    by_cases h : n < p*2^k
    · exact .inl (ih n h hb)
    · have hl : p*2^k ≤ n := by omega
      rw [pow_succ,← mul_assoc] at hn
      exact .inr ⟨hl,ih _ (by omega) (by rwa [Nat.sub_mul_mod hl])⟩

lemma shifted (a k i n : ℕ)
    (h : ((tree a k i) <<< (2*i^2)).testBit n = true) :
    ∃ b d : ℕ, a.testBit b = true ∧ n = b+2*d^2 := by
  obtain ⟨j,hj,e⟩ := unshift _ _ _ h
  obtain ⟨b,d,hb,he⟩ := tree_sound _ _ _ _ hj
  exact ⟨b,d,hb,by omega⟩

lemma direct_one (n b d : ℕ) (hb : base1.testBit b = true)
    (e : n = b+2*d^2) : Direct n := by
  obtain ⟨m,z,y,s,hs,hy⟩ := make_sound 393216 364 328 1 8 b hb
  refine ⟨m,y,z,d,s,?_,by omega,?_⟩
  · have : (s : ℤ) + y = (m : ℤ)^3 + 2*z := by
      rw [one_mul] at hs
      exact_mod_cast hs
    omega
  · rw [e,hy]
    push_cast
    rfl

lemma small_unscaled (n : ℕ) (hn : n ≤ 36000000) (hd : ¬16 ∣ n) : Direct n := by
  have h : need1.testBit n = true := by
    rw [need1,Nat.testBit_and,Bool.and_eq_true,low_bit]
    refine ⟨tile_complete _ _ _ _ (by norm_num; omega) ?_,by omega⟩
    have all : ∀ i : Fin 16, i.val ≠ 0 → (65534 : ℕ).testBit i.val = true := by decide
    exact all ⟨n%16,by omega⟩ (by dsimp; omega)
  have hit := apply_mask _ _ n test1 h
  rw [shift1,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_or,Bool.or_eq_true] at hit
  rcases hit with (h1|h2)|hex
  · obtain ⟨b,d,hb,e⟩ := tree_sound _ _ _ _ h1
    exact direct_one n b d hb (by simpa using e)
  · obtain ⟨j,hj,ej⟩ := unshift _ _ _ h2
    obtain ⟨b,d,hb,e⟩ := tree_sound _ _ _ _ hj
    norm_num at e
    exact direct_one n b d hb (by omega)
  · simp only [extra1,Nat.testBit_or,Bool.or_eq_true,Nat.one_shiftLeft,
      Nat.testBit_two_pow,decide_eq_true_eq] at hex
    rcases hex with rfl|rfl
    · exact ⟨0,3,1,1,-1,by decide⟩
    · exact ⟨0,3,0,8,-3,by decide⟩

lemma direct_two (n b d : ℕ) (hb : base2.testBit b = true)
    (e : n = b+2*d^2) : Direct (16*n) := by
  rw [base2,computed] at hb
  obtain ⟨m,z,y,s,hs,hy⟩ := make_sound _ _ _ _ _ _ hb
  apply direct_sixteen n m y z d s
  · have : (s : ℤ) + y = 2*(m : ℤ)^3 + 2*z := by exact_mod_cast hs
    omega
  · omega
  · rw [e,hy]
    push_cast
    rfl

lemma extra_two (n : ℕ) (h : extra2.testBit n = true) : Direct (16*n) := by
  simp only [extra2,Nat.testBit_or,Bool.or_eq_true,Nat.one_shiftLeft,
    Nat.testBit_two_pow,decide_eq_true_eq] at h
  rcases h with ((((rfl|rfl)|rfl)|rfl)|rfl)|rfl
  · exact ⟨0,2,2,0,2,by decide⟩
  · exact ⟨0,10,2,12,-6,by decide⟩
  · exact ⟨0,10,2,16,-6,by decide⟩
  · exact ⟨2,16,0,20,-8,by decide⟩
  · exact ⟨0,2,10,16,18,by decide⟩
  · exact ⟨0,2,10,24,18,by decide⟩

lemma pair_bit (a b n : ℕ) (hn : n ≤ 142000000) (h : n%240 = a ∨ n%240 = b) :
    (pair a b).testBit n = true := by
  apply tile_complete _ _ _ _ (by norm_num; omega)
  simp only [Nat.testBit_or,Bool.or_eq_true,Nat.one_shiftLeft,
    Nat.testBit_two_pow,decide_eq_true_eq]
  exact Or.imp Eq.symm Eq.symm h

lemma need_two (n : ℕ) (hn : n ≤ 2250000 ∨ Extra (16*n)) (hd : ¬4 ∣ n) :
    need2.testBit n = true ∧ n < 142000001 := by
  simp only [need2,Nat.testBit_or,Bool.or_eq_true,Nat.testBit_and,Bool.and_eq_true,low_bit]
  rcases hn with hn|⟨a,ha,he⟩
  · have all : ∀ i : Fin 4, i.val ≠ 0 → (14 : ℕ).testBit i.val = true := by decide
    exact ⟨.inl (.inl (.inl ⟨tile_complete _ _ _ _ (by norm_num; omega)
      (all ⟨n%4,by omega⟩ (by dsimp; omega)),by omega⟩)),by omega⟩
  · have : a = n := by omega
    subst a
    rcases he with ⟨e,f⟩ | ⟨e,f⟩ | ⟨e,f⟩
    · exact ⟨.inl (.inl (.inr ⟨pair_bit _ _ _ f e,by omega⟩)),by omega⟩
    · exact ⟨.inl (.inr ⟨pair_bit _ _ _ (by omega) e,by omega⟩),by omega⟩
    · exact ⟨.inr ⟨pair_bit _ _ _ (by omega) (.inl e),by omega⟩,by omega⟩

lemma range_two (n l u i j k t : ℕ) (h : need2.testBit n = true)
    (e : ((shift2 i ||| (tree base2 k j <<< t) ||| extra2) &&&
      (need2 &&& span l u)) = (need2 &&& span l u))
    (et : t = 2*j^2) (hl : l ≤ n) (hu : n < u) : Direct (16*n) := by
  have hr : (need2 &&& span l u).testBit n = true := by
    rw [Nat.testBit_and,Bool.and_eq_true,span,Nat.testBit_shiftLeft,Bool.and_eq_true,
      decide_eq_true_eq,low_bit]
    exact ⟨h,hl,by omega⟩
  have hx := apply_mask _ _ _ e hr
  rw [Nat.testBit_or,Bool.or_eq_true,Nat.testBit_or,Bool.or_eq_true] at hx
  rcases hx with (h1|h2)|h3
  · obtain ⟨b,d,hb,he⟩ := shifted base2 11 i n h1
    exact direct_two _ _ _ hb he
  · subst t
    obtain ⟨b,d,hb,he⟩ := shifted base2 k j n h2
    exact direct_two _ _ _ hb he
  · exact extra_two n h3

theorem direct_coverage : DirectCoverage := by
  intro n hd hn
  by_cases h16 : 16 ∣ n
  · obtain ⟨a,rfl⟩ := h16
    obtain ⟨h,hmax⟩ := need_two a (hn.imp_left (by omega)) (by omega)
    by_cases h0 : a < 9306112
    · exact range_two a 0 9306112 0 2048 7 8388608 h check0 (by decide) (by omega) h0
    by_cases h1 : a < 34471936
    · exact range_two a 9306112 34471936 2048 4096 7 33554432 h check1 (by decide) (by omega) h1
    by_cases h2 : a < 76414976
    · exact range_two a 34471936 76414976 4096 6144 7 75497472 h check2 (by decide) (by omega) h2
    exact range_two a 76414976 142000001 6144 8192 8 134217728 h check3 (by decide) (by omega) hmax
  · rcases hn with hn|⟨a,ha,_⟩
    · exact small_unscaled n hn h16
    · exact (h16 ⟨a,ha⟩).elim

end Sun273568.D
#print axioms Sun273568.D.direct_coverage
