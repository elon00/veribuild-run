import LeanVerify.Correctness
namespace LeanVerify
def veribuild_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veribuild_runMint veribuild_runInit 2 (2 * veribuild_runUnitCostWei)).isSome = true := by decide
example : veribuild_runMint { veribuild_runInit with locked := 2 } 1 veribuild_runUnitCostWei = none := by decide
example : veribuild_runAcceptOwner veribuild_runInit 0 = none := by decide
end LeanVerify
