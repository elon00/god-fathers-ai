-- Grounded in god-fathers-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def god_fathers_aiUnitCostWei : Nat := 1
def god_fathers_aiMaxCap : Nat := 10000
def god_fathers_aiDecimals : Nat := 9
inductive GodFathersAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
