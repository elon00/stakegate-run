import LeanVerify.Correctness
namespace LeanVerify
def stakegate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakegate_runMint stakegate_runInit 2 (2 * stakegate_runUnitCostWei)).isSome = true := by decide
example : stakegate_runMint { stakegate_runInit with locked := 2 } 1 stakegate_runUnitCostWei = none := by decide
example : stakegate_runAcceptOwner stakegate_runInit 0 = none := by decide
end LeanVerify
