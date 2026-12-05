-- Grounded in merqle-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def merqle_gateUnitCostWei : Nat := 100000
def merqle_gateMaxCap : Nat := 10000
def merqle_gateDecimals : Nat := 18
inductive MerqleGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
