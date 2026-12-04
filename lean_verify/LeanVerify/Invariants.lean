import LeanVerify.Transitions
namespace LeanVerify
def quantxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
