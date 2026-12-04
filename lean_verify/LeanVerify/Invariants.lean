import LeanVerify.Transitions
namespace LeanVerify
def interledgerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= interledgerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
