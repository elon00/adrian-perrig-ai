import LeanVerify.Invariants
namespace LeanVerify
theorem adrian_perrig_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : adrian_perrig_aiMint st amt val = none := by
  simp [adrian_perrig_aiMint, hLock]

theorem adrian_perrig_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * adrian_perrig_aiUnitCostWei) : adrian_perrig_aiMint st amt val = none := by
  unfold adrian_perrig_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem adrian_perrig_ai_zero_owner_rejected (st : ContractState) :
    adrian_perrig_aiAcceptOwner st 0 = none := by
  simp [adrian_perrig_aiAcceptOwner]
end LeanVerify
