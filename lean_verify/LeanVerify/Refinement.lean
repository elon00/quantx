import LeanVerify.Correctness
namespace LeanVerify
def quantxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantxMint quantxInit 2 (2 * quantxUnitCostWei)).isSome = true := by decide
example : quantxMint { quantxInit with locked := 2 } 1 quantxUnitCostWei = none := by decide
example : quantxAcceptOwner quantxInit 0 = none := by decide
end LeanVerify
