import LeanVerify.Correctness
namespace LeanVerify
def riemann_zeta_randomnessInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (riemann_zeta_randomnessMint riemann_zeta_randomnessInit 2 (2 * riemann_zeta_randomnessUnitCostWei)).isSome = true := by decide
example : riemann_zeta_randomnessMint { riemann_zeta_randomnessInit with locked := 2 } 1 riemann_zeta_randomnessUnitCostWei = none := by decide
example : riemann_zeta_randomnessAcceptOwner riemann_zeta_randomnessInit 0 = none := by decide
end LeanVerify
