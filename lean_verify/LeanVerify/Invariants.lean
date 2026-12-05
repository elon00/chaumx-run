import LeanVerify.Transitions
namespace LeanVerify
def chaumx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chaumx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
