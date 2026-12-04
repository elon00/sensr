import LeanVerify.Transitions
namespace LeanVerify
def sensrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sensrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
