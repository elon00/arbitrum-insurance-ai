import LeanVerify.Correctness
namespace LeanVerify
def arbitrum_insurance_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (arbitrum_insurance_aiMint arbitrum_insurance_aiInit 2 (2 * arbitrum_insurance_aiUnitCostWei)).isSome = true := by decide
example : arbitrum_insurance_aiMint { arbitrum_insurance_aiInit with locked := 2 } 1 arbitrum_insurance_aiUnitCostWei = none := by decide
example : arbitrum_insurance_aiAcceptOwner arbitrum_insurance_aiInit 0 = none := by decide
end LeanVerify
