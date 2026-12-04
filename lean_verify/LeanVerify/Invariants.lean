import LeanVerify.Transitions
namespace LeanVerify
def brazexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= brazexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
