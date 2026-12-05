-- Grounded in nanopay-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nanopay_runUnitCostWei : Nat := 100000
def nanopay_runMaxCap : Nat := 10000
def nanopay_runDecimals : Nat := 18
inductive NanopayRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
