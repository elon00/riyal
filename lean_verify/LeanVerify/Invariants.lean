import LeanVerify.Transitions
namespace LeanVerify
def riyalSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= riyalMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
