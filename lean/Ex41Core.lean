/-!
Minsky likeness, 2026-12-14. Check for REFUTATION.md line (iv). Core Lean only (no Mathlib
build is present on the box today). Bastounis-Circelli-Hansen, arXiv:2610.08144v1, Example 4.1
and section 4.2, abstracted: B : Nat -> Prop stands for B_e(n). The rational r_e = 1/(n_e+1) is
replaced by n_e itself and the identity by (n+1)*(n+1) = n*n + 2*n + 1, which keeps the shape:
an elementary identity about 'the least n such that B n'. Nothing here decides (exists n, B n).
-/
namespace MinskyEx41

theorem ident (a : Nat) : (a + 1) * (a + 1) = a * a + 2 * a + 1 := by
  simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]; omega

def IsLeast (B : Nat → Prop) (n : Nat) : Prop := B n ∧ ∀ m, m < n → ¬ B m

theorem least_exists (B : Nat → Prop) (h : ∃ n, B n) : ∃ n, IsLeast B n := by
  apply Classical.byContradiction
  intro hno
  have key : ∀ n, ∀ m, m ≤ n → ¬ B m := by
    intro n
    induction n with
    | zero =>
      intro m hm hb
      have h0 : m = 0 := by omega
      subst h0
      exact hno ⟨0, hb, fun k hk => by omega⟩
    | succ n ih =>
      intro m hm hb
      cases Nat.lt_or_ge m (n+1) with
      | inl hlt => exact ih m (by omega) hb
      | inr hge =>
        have : m = n + 1 := by omega
        subst this
        exact hno ⟨n+1, hb, fun k hk hbk => ih k (by omega) hbk⟩
  obtain ⟨n, hn⟩ := h
  exact key n n (Nat.le_refl n) hn

/-- Junk-value mistranslation, the shape of the paper's sInf example: a total 'least' that
silently returns 0 when there is none. Here modelled by any default d. -/
theorem junk_proves_anything (d : Nat) : (d + 1) * (d + 1) = d * d + 2 * d + 1 := ident d

/-- Translation A: presupposition as hypothesis. Uniform in B; no decision needed. -/
theorem ex41_conditional (B : Nat → Prop) :
    ∀ n, IsLeast B n → (n + 1) * (n + 1) = n * n + 2 * n + 1 := fun n _ => ident n

/-- Translation B (Russell, On Denoting 1905 / PM *14): 'the least n with B is such that phi'. -/
def RussellEx41 (B : Nat → Prop) : Prop :=
  ∃ n, IsLeast B n ∧ (n + 1) * (n + 1) = n * n + 2 * n + 1

/-- Its TRUTH is exactly the presupposition (Sigma_2-hard as e varies, per the paper's Thm A.3);
its WRITING is a fixed template, the same for every B. -/
theorem russell_iff_presupposition (B : Nat → Prop) : RussellEx41 B ↔ ∃ n, B n := by
  constructor
  · intro ⟨n, ⟨hn, _⟩, _⟩; exact ⟨n, hn⟩
  · intro h
    obtain ⟨n, hl⟩ := least_exists B h
    exact ⟨n, hl, ident n⟩

/-- The paper's own instance (4.2): p_e(n,x1,x2) = x1 + x2 - n over Int. Every n has the
root (n,0), so B_e is empty and the Russellian translation is provably FALSE. -/
def Be (n : Nat) : Prop := ∀ x1 x2 : Nat, ((x1 : Int) + x2 - n) ≠ 0

theorem Be_empty : ¬ ∃ n, Be n := by
  intro ⟨n, hn⟩
  exact hn n 0 (by omega)

theorem russell_instance_false : ¬ RussellEx41 Be := by
  intro h; exact Be_empty ((russell_iff_presupposition Be).mp h)

end MinskyEx41

#print axioms MinskyEx41.ex41_conditional
#print axioms MinskyEx41.russell_iff_presupposition
#print axioms MinskyEx41.russell_instance_false
