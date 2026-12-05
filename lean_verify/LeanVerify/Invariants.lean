import LeanVerify.Transitions
namespace LeanVerify
def batcher_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= batcher_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
