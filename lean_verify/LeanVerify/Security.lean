import LeanVerify.Invariants
namespace LeanVerify
theorem poisex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poisexMint st amt val = none := by
  simp [poisexMint, hLock]

theorem poisex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poisexUnitCostWei) : poisexMint st amt val = none := by
  unfold poisexMint
  simp [Nat.not_le_of_lt hUnder]

theorem poisex_zero_owner_rejected (st : ContractState) :
    poisexAcceptOwner st 0 = none := by
  simp [poisexAcceptOwner]
end LeanVerify
