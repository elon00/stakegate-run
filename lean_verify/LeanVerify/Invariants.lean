import LeanVerify.Transitions
namespace LeanVerify
def stakegate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakegate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
