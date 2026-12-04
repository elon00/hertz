-- Grounded in hertz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hertzUnitCostWei : Nat := 1
def hertzMaxCap : Nat := 10000
def hertzDecimals : Nat := 9
inductive HertzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
