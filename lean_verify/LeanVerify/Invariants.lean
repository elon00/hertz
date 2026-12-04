import LeanVerify.Transitions
namespace LeanVerify
def hertzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hertzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
