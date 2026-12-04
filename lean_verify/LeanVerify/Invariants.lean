import LeanVerify.Transitions
namespace LeanVerify
def bulletxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bulletxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
