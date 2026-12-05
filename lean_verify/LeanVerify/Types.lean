-- Grounded in arbitrum-insurance-ai (contracts/ArbitrumStylusInsurance.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def arbitrum_insurance_aiUnitCostWei : Nat := 100000
def arbitrum_insurance_aiMaxCap : Nat := 10000
def arbitrum_insurance_aiDecimals : Nat := 9
inductive ArbitrumInsuranceAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
