import LeanVerify.Transitions
namespace LeanVerify
def adrian_perrig_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= adrian_perrig_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
