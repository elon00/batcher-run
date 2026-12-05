import LeanVerify.Invariants
namespace LeanVerify
theorem batcher_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : batcher_runMint st amt val = none := by
  simp [batcher_runMint, hLock]

theorem batcher_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * batcher_runUnitCostWei) : batcher_runMint st amt val = none := by
  unfold batcher_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem batcher_run_zero_owner_rejected (st : ContractState) :
    batcher_runAcceptOwner st 0 = none := by
  simp [batcher_runAcceptOwner]
end LeanVerify
