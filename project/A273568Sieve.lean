import Std
namespace Sun273568

def qr (p m i : Nat) (strict : Bool) : Bool :=
  (List.range p).any fun j =>
    (!strict || j != 0) && (22*i+j^2)%p == (4*m^6)%p

def bits (f : Nat → Bool) : Nat → Nat
  | 0 => 0
  | i+1 => bits f i ||| (if f i then 1 <<< i else 0)

def repeatBits (p a : Nat) : Nat → Nat
  | 0 => a
  | k+1 =>
    let b := repeatBits p a k
    b ||| (b <<< (p * 2^k))

def qrMask (p m depth : Nat) (strict : Bool) : Nat :=
  repeatBits p (bits (fun i => qr p m i strict) p) depth

def goodBits (m : Nat) : Nat :=
  let a := qrMask 17 m 18 true
  let b := qrMask 19 m 18 true
  let c := qrMask 23 m 18 true
  let d := qrMask 29 m 17 true
  let anyPair := ((a ||| b) &&& (c ||| d)) ||| (a &&& b) ||| (c &&& d)
  let both := qrMask 3 m 21 true &&& qrMask 5 m 20 true
  let weak := qrMask 3 m 21 false &&& qrMask 5 m 20 false
  (both &&& (a ||| b ||| c ||| d)) ||| (weak &&& anyPair)

def through : Nat → Nat
  | 0 => 0
  | m+1 => through m ||| (if (m+1)%11 = 0 then 0 else goodBits (m+1))

def full : Nat := (1 <<< 3231615) - 1

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000 in
theorem sieve_check : through 45 &&& full = full := by decide +kernel

theorem bits_sound (f : Nat → Bool) (p i : Nat)
    (h : (bits f p).testBit i = true) : i < p ∧ f i = true := by
  induction p with
  | zero => simp [bits] at h
  | succ p ih =>
    rw [bits, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨Nat.lt_succ_of_lt (ih h).1,(ih h).2⟩
    split at h
    next hf =>
      simp only [Nat.one_shiftLeft, Nat.testBit_two_pow, decide_eq_true_eq] at h
      subst i
      exact ⟨Nat.lt_succ_self p,hf⟩
    next => simp at h

theorem repeat_sound (p : Nat) (f : Nat → Bool) (k i : Nat)
    (h : (repeatBits p (bits f p) k).testBit i = true) : f (i%p) = true := by
  induction k generalizing i with
  | zero =>
    have hb := bits_sound f p i h
    rw [Nat.mod_eq_of_lt hb.1]
    exact hb.2
  | succ k ih =>
    simp only [repeatBits, Nat.testBit_or, Nat.testBit_shiftLeft, Bool.or_eq_true,
      Bool.and_eq_true, decide_eq_true_eq] at h
    rcases h with h | ⟨hle,h⟩
    · exact ih i h
    · have e := ih _ h
      rwa [Nat.sub_mul_mod hle] at e

def Root (n m p : Nat) (strict : Bool) : Prop :=
  ∃ j : Nat, j < p ∧ (strict = true → j ≠ 0) ∧
    (22*n+j^2)%p = (4*m^6)%p

theorem decode (n m p k : Nat) (s : Bool) (hp : p ∣ 3231615)
    (h : (qrMask p m k s).testBit (n%3231615) = true) : Root n m p s := by
  have hh := repeat_sound p (fun i => qr p m i s) k (n%3231615) h
  rw [Nat.mod_mod_of_dvd n hp] at hh
  simp only [qr, List.any_eq_true, List.mem_range, Bool.and_eq_true, beq_iff_eq] at hh
  obtain ⟨j,hj,hs,he⟩ := hh
  refine ⟨j,hj,?_,?_⟩
  · intro e
    subst s
    simpa using hs
  rw [Nat.add_mod, Nat.mul_mod_mod, ← Nat.add_mod] at he
  exact he

def Pattern (R : Nat → Bool → Prop) : Prop :=
  ((R 3 true ∧ R 5 true) ∧ (((R 17 true ∨ R 19 true) ∨ R 23 true) ∨ R 29 true)) ∨
  ((R 3 false ∧ R 5 false) ∧
    ((((R 17 true ∨ R 19 true) ∧ (R 23 true ∨ R 29 true)) ∨
      (R 17 true ∧ R 19 true)) ∨ (R 23 true ∧ R 29 true)))

theorem good_sound (n m : Nat) (h : (goodBits m).testBit (n%3231615) = true) :
    Pattern (Root n m) := by
  have ha := decode n m 17 18 true (by decide)
  have hb := decode n m 19 18 true (by decide)
  have hc := decode n m 23 18 true (by decide)
  have hd := decode n m 29 17 true (by decide)
  have hf := decode n m 3 21 true (by decide)
  have hg := decode n m 5 20 true (by decide)
  have hu := decode n m 3 21 false (by decide)
  have hv := decode n m 5 20 false (by decide)
  simp only [goodBits, Nat.testBit_or, Nat.testBit_and, Bool.or_eq_true, Bool.and_eq_true] at h
  rcases h with ⟨⟨f,g⟩,e⟩ | ⟨⟨u,v⟩,e⟩
  · exact Or.inl ⟨⟨hf f,hg g⟩, Or.imp (Or.imp (Or.imp ha hb) hc) hd e⟩
  · refine Or.inr ⟨⟨hu u,hv v⟩,?_⟩
    rcases e with (⟨x,y⟩ | ⟨x,y⟩) | ⟨x,y⟩
    · exact Or.inl (Or.inl ⟨Or.imp ha hb x, Or.imp hc hd y⟩)
    · exact Or.inl (Or.inr ⟨ha x,hb y⟩)
    · exact Or.inr ⟨hc x,hd y⟩

theorem through_sound (n k : Nat) (h : (through k).testBit (n%3231615) = true) :
    ∃ m, 1 ≤ m ∧ m ≤ k ∧ m%11 ≠ 0 ∧ Pattern (Root n m) := by
  induction k with
  | zero => simp [through] at h
  | succ k ih =>
    rw [through, Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with h | h
    · obtain ⟨m,h1,h2,h3,h4⟩ := ih h
      exact ⟨m,h1,Nat.le_succ_of_le h2,h3,h4⟩
    split at h
    next => simp at h
    next hn => exact ⟨k+1,Nat.succ_pos k,Nat.le_refl _,hn,good_sound n (k+1) h⟩

theorem residue_coverage (n : Nat) :
    ∃ m, 1 ≤ m ∧ m ≤ 45 ∧ m%11 ≠ 0 ∧ Pattern (Root n m) := by
  have hfull : full.testBit (n%3231615) = true := by
    have hall (i j : Nat) (hij : j < i) : ((1 <<< i) - 1 : Nat).testBit j = true := by
      rw [Nat.one_shiftLeft, Nat.testBit_two_pow_sub_one]
      exact decide_eq_true hij
    exact hall _ _ (Nat.mod_lt _ (by decide))
  have h := congrArg (fun z : Nat => z.testBit (n%3231615)) sieve_check
  change (through 45 &&& full).testBit (n%3231615) = _ at h
  rw [Nat.testBit_and, hfull, Bool.and_true] at h
  exact through_sound n 45 h

end Sun273568
#print axioms Sun273568.residue_coverage
