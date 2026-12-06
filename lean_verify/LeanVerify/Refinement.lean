import LeanVerify.Correctness
namespace LeanVerify
def tbillx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tbillx_runMint tbillx_runInit 2 (2 * tbillx_runUnitCostWei)).isSome = true := by decide
example : tbillx_runMint { tbillx_runInit with locked := 2 } 1 tbillx_runUnitCostWei = none := by decide
example : tbillx_runAcceptOwner tbillx_runInit 0 = none := by decide
end LeanVerify
