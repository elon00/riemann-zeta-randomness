import LeanVerify.Invariants
namespace LeanVerify
theorem riemann_zeta_randomness_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : riemann_zeta_randomnessMint st amt val = none := by
  simp [riemann_zeta_randomnessMint, hLock]

theorem riemann_zeta_randomness_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * riemann_zeta_randomnessUnitCostWei) : riemann_zeta_randomnessMint st amt val = none := by
  unfold riemann_zeta_randomnessMint
  simp [Nat.not_le_of_lt hUnder]

theorem riemann_zeta_randomness_zero_owner_rejected (st : ContractState) :
    riemann_zeta_randomnessAcceptOwner st 0 = none := by
  simp [riemann_zeta_randomnessAcceptOwner]
end LeanVerify
