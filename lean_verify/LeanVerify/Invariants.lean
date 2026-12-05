import LeanVerify.Transitions
namespace LeanVerify
def nanopay_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nanopay_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
