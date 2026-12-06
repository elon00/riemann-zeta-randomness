import LeanVerify.State
namespace LeanVerify
def riemann_zeta_randomnessMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * riemann_zeta_randomnessUnitCostWei then none
  else if st.totalSupply + amount > riemann_zeta_randomnessMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def riemann_zeta_randomnessAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
