import LeanVerify.Correctness
namespace LeanVerify
def desktop_tutorialInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (desktop_tutorialMint desktop_tutorialInit 2 (2 * desktop_tutorialUnitCostWei)).isSome = true := by decide
example : desktop_tutorialMint { desktop_tutorialInit with locked := 2 } 1 desktop_tutorialUnitCostWei = none := by decide
example : desktop_tutorialAcceptOwner desktop_tutorialInit 0 = none := by decide
end LeanVerify
