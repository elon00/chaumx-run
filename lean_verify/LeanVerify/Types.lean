-- Grounded in chaumx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chaumx_runUnitCostWei : Nat := 100000
def chaumx_runMaxCap : Nat := 10000
def chaumx_runDecimals : Nat := 18
inductive ChaumxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
