import LeanVerify.Correctness
namespace LeanVerify
def forayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (forayMint forayInit 2 (2 * forayUnitCostWei)).isSome = true := by decide
example : forayMint { forayInit with locked := 2 } 1 forayUnitCostWei = none := by decide
example : forayAcceptOwner forayInit 0 = none := by decide
end LeanVerify
