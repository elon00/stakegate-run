-- Grounded in stakegate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakegate_runUnitCostWei : Nat := 100000
def stakegate_runMaxCap : Nat := 10000
def stakegate_runDecimals : Nat := 18
inductive StakegateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
