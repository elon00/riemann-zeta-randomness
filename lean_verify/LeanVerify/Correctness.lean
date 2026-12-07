import LeanVerify.Security
namespace LeanVerify
theorem riemann_zeta_randomness_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : riemann_zeta_randomnessMint st amt val = some st') :
    st'.totalSupply <= riemann_zeta_randomnessMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold riemann_zeta_randomnessMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem riemann_zeta_randomness_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : riemann_zeta_randomnessMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold riemann_zeta_randomnessMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
