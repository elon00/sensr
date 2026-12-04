-- Grounded in sensr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sensrUnitCostWei : Nat := 1
def sensrMaxCap : Nat := 10000
def sensrDecimals : Nat := 9
inductive SensrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
