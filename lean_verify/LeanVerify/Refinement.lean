import LeanVerify.Correctness
namespace LeanVerify
def interledgerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (interledgerMint interledgerInit 2 (2 * interledgerUnitCostWei)).isSome = true := by decide
example : interledgerMint { interledgerInit with locked := 2 } 1 interledgerUnitCostWei = none := by decide
example : interledgerAcceptOwner interledgerInit 0 = none := by decide
end LeanVerify
