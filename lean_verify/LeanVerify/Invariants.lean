import LeanVerify.Transitions
namespace LeanVerify
def yieldr_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yieldr_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
