-- Grounded in yieldr-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yieldr_runUnitCostWei : Nat := 100000
def yieldr_runMaxCap : Nat := 10000
def yieldr_runDecimals : Nat := 18
inductive YieldrRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
