import LeanVerify.Correctness
namespace LeanVerify
def chaumx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chaumx_runMint chaumx_runInit 2 (2 * chaumx_runUnitCostWei)).isSome = true := by decide
example : chaumx_runMint { chaumx_runInit with locked := 2 } 1 chaumx_runUnitCostWei = none := by decide
example : chaumx_runAcceptOwner chaumx_runInit 0 = none := by decide
end LeanVerify
