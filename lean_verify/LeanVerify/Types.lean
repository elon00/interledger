-- Grounded in interledger (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def interledgerUnitCostWei : Nat := 100000
def interledgerMaxCap : Nat := 10000
def interledgerDecimals : Nat := 18
inductive InterledgerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
