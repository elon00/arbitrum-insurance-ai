import LeanVerify.Invariants
namespace LeanVerify
theorem arbitrum_insurance_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arbitrum_insurance_aiMint st amt val = none := by
  simp [arbitrum_insurance_aiMint, hLock]

theorem arbitrum_insurance_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arbitrum_insurance_aiUnitCostWei) : arbitrum_insurance_aiMint st amt val = none := by
  unfold arbitrum_insurance_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem arbitrum_insurance_ai_zero_owner_rejected (st : ContractState) :
    arbitrum_insurance_aiAcceptOwner st 0 = none := by
  simp [arbitrum_insurance_aiAcceptOwner]
end LeanVerify
