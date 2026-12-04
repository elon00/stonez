-- Grounded in stonez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stonezUnitCostWei : Nat := 1
def stonezMaxCap : Nat := 10000
def stonezDecimals : Nat := 9
inductive StonezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
