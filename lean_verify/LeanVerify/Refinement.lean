import LeanVerify.Correctness
namespace LeanVerify
def bulletxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bulletxMint bulletxInit 2 (2 * bulletxUnitCostWei)).isSome = true := by decide
example : bulletxMint { bulletxInit with locked := 2 } 1 bulletxUnitCostWei = none := by decide
example : bulletxAcceptOwner bulletxInit 0 = none := by decide
end LeanVerify
