-- Grounded in riyal (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def riyalUnitCostWei : Nat := 1
def riyalMaxCap : Nat := 10000
def riyalDecimals : Nat := 9
inductive RiyalErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
