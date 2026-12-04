import LeanVerify.Correctness
namespace LeanVerify
def brazexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (brazexMint brazexInit 2 (2 * brazexUnitCostWei)).isSome = true := by decide
example : brazexMint { brazexInit with locked := 2 } 1 brazexUnitCostWei = none := by decide
example : brazexAcceptOwner brazexInit 0 = none := by decide
end LeanVerify
