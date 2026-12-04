import LeanVerify.Transitions
namespace LeanVerify
def edictSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= edictMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
