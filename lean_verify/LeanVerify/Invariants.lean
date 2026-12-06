import LeanVerify.Transitions
namespace LeanVerify
def tbillx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tbillx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
