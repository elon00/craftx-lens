import LeanVerify.Correctness
namespace LeanVerify
def craftx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (craftx_lensMint craftx_lensInit 2 (2 * craftx_lensUnitCostWei)).isSome = true := by decide
example : craftx_lensMint { craftx_lensInit with locked := 2 } 1 craftx_lensUnitCostWei = none := by decide
example : craftx_lensAcceptOwner craftx_lensInit 0 = none := by decide
end LeanVerify
