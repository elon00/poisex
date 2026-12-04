-- Grounded in poisex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poisexUnitCostWei : Nat := 1
def poisexMaxCap : Nat := 10000
def poisexDecimals : Nat := 9
inductive PoisexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
