import LeanVerify.Transitions
namespace LeanVerify
def stonezSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stonezMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
