-- Grounded in foray (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def forayUnitCostWei : Nat := 1
def forayMaxCap : Nat := 10000
def forayDecimals : Nat := 9
inductive ForayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
