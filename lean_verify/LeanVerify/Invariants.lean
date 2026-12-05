import LeanVerify.Transitions
namespace LeanVerify
def arbitrum_insurance_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= arbitrum_insurance_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
