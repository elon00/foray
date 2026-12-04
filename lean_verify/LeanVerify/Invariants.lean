import LeanVerify.Transitions
namespace LeanVerify
def foraySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= forayMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
