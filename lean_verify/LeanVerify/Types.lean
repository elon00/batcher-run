-- Grounded in batcher-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def batcher_runUnitCostWei : Nat := 100000
def batcher_runMaxCap : Nat := 10000
def batcher_runDecimals : Nat := 18
inductive BatcherRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
