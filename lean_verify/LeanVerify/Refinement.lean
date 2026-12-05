import LeanVerify.Correctness
namespace LeanVerify
def god_fathers_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (god_fathers_aiMint god_fathers_aiInit 2 (2 * god_fathers_aiUnitCostWei)).isSome = true := by decide
example : god_fathers_aiMint { god_fathers_aiInit with locked := 2 } 1 god_fathers_aiUnitCostWei = none := by decide
example : god_fathers_aiAcceptOwner god_fathers_aiInit 0 = none := by decide
end LeanVerify
