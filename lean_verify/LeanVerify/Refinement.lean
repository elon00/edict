import LeanVerify.Correctness
namespace LeanVerify
def edictInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (edictMint edictInit 2 (2 * edictUnitCostWei)).isSome = true := by decide
example : edictMint { edictInit with locked := 2 } 1 edictUnitCostWei = none := by decide
example : edictAcceptOwner edictInit 0 = none := by decide
end LeanVerify
