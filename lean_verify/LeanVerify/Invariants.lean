import LeanVerify.Transitions
namespace LeanVerify
def veribuild_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veribuild_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
