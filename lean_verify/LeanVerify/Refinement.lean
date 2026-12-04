import LeanVerify.Correctness
namespace LeanVerify
def stonezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stonezMint stonezInit 2 (2 * stonezUnitCostWei)).isSome = true := by decide
example : stonezMint { stonezInit with locked := 2 } 1 stonezUnitCostWei = none := by decide
example : stonezAcceptOwner stonezInit 0 = none := by decide
end LeanVerify
