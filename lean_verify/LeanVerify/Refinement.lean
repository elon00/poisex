import LeanVerify.Correctness
namespace LeanVerify
def poisexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (poisexMint poisexInit 2 (2 * poisexUnitCostWei)).isSome = true := by decide
example : poisexMint { poisexInit with locked := 2 } 1 poisexUnitCostWei = none := by decide
example : poisexAcceptOwner poisexInit 0 = none := by decide
end LeanVerify
