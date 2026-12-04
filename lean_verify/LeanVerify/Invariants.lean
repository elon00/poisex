import LeanVerify.Transitions
namespace LeanVerify
def poisexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= poisexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
