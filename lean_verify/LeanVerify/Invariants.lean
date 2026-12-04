import LeanVerify.Transitions
namespace LeanVerify
def desktop_tutorialSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= desktop_tutorialMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
