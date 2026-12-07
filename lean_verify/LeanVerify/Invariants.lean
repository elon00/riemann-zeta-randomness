import LeanVerify.Transitions
namespace LeanVerify
def riemann_zeta_randomnessSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= riemann_zeta_randomnessMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
