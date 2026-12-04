-- Grounded in quantx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quantxUnitCostWei : Nat := 1
def quantxMaxCap : Nat := 10000
def quantxDecimals : Nat := 9
inductive QuantxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
