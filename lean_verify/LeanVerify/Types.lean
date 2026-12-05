-- Grounded in craftx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def craftx_lensUnitCostWei : Nat := 100000
def craftx_lensMaxCap : Nat := 10000
def craftx_lensDecimals : Nat := 18
inductive CraftxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
