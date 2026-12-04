-- Grounded in brazex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def brazexUnitCostWei : Nat := 1
def brazexMaxCap : Nat := 10000
def brazexDecimals : Nat := 9
inductive BrazexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
