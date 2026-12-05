import LeanVerify.Correctness
namespace LeanVerify
def batcher_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (batcher_runMint batcher_runInit 2 (2 * batcher_runUnitCostWei)).isSome = true := by decide
example : batcher_runMint { batcher_runInit with locked := 2 } 1 batcher_runUnitCostWei = none := by decide
example : batcher_runAcceptOwner batcher_runInit 0 = none := by decide
end LeanVerify
