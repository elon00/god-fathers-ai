import LeanVerify.Transitions
namespace LeanVerify
def god_fathers_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= god_fathers_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
