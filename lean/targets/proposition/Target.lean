import Mathlib

universe u

def wishpool_target_prop : Prop :=
  ∀ (R S : Type u) [CommRing R] [CommRing S]
    [IsNoetherianRing R] [IsNoetherianRing S] [IsLocalRing R] [IsLocalRing S]
    [Infinite (IsLocalRing.ResidueField R)] [Infinite (IsLocalRing.ResidueField S)]
    [Algebra R S] [Module.Flat R S],
    let m := IsLocalRing.maximalIdeal R
    let n := IsLocalRing.maximalIdeal S
    let isCohenMacaulay (A : Type u) [CommRing A] (maximal : Ideal A) : Prop :=
      ∃ d : ℕ, ringKrullDim A = ((d : ENat) : WithBot ENat) ∧
        ∃ x : Fin d → A,
          (∀ i, x i ∈ maximal) ∧
          ∀ i : Fin d,
            let earlier := Ideal.span {y : A | ∃ j : Fin d, j < i ∧ x j = y}
            ∀ a : A, x i * a ∈ earlier → a ∈ earlier
    let isReduction (A : Type u) [CommRing A] (I J : Ideal A) : Prop :=
      I ≤ J ∧ ∃ e : ℕ, 0 < e ∧ I * J ^ e = J ^ (e + 1)
    let isMinimalReduction (A : Type u) [CommRing A] (I J : Ideal A) : Prop :=
      isReduction A I J ∧
        ∀ K : Ideal A, K ≤ I → isReduction A K J → K = I
    let hasReductionNumber (A : Type u) [CommRing A] (J : Ideal A) (r : ℕ) : Prop :=
      IsLeast {t : ℕ | ∃ I : Ideal A, isMinimalReduction A I J ∧
        IsLeast {e : ℕ | I * J ^ e = J ^ (e + 1)} t} r
    Function.Injective (algebraMap R S) →
      Ideal.comap (algebraMap R S) n = m →
      isCohenMacaulay R m → isCohenMacaulay S n →
      ∃ rR rS : ℕ, hasReductionNumber R m rR ∧ hasReductionNumber S n rS ∧ rR ≤ rS
