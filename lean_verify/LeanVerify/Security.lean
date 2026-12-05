import LeanVerify.Invariants
namespace LeanVerify
theorem god_fathers_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : god_fathers_aiMint st amt val = none := by
  simp [god_fathers_aiMint, hLock]

theorem god_fathers_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * god_fathers_aiUnitCostWei) : god_fathers_aiMint st amt val = none := by
  unfold god_fathers_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem god_fathers_ai_zero_owner_rejected (st : ContractState) :
    god_fathers_aiAcceptOwner st 0 = none := by
  simp [god_fathers_aiAcceptOwner]
end LeanVerify
