import LeanVerify.Invariants
namespace LeanVerify
theorem desktop_tutorial_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : desktop_tutorialMint st amt val = none := by
  simp [desktop_tutorialMint, hLock]

theorem desktop_tutorial_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * desktop_tutorialUnitCostWei) : desktop_tutorialMint st amt val = none := by
  unfold desktop_tutorialMint
  simp [Nat.not_le_of_lt hUnder]

theorem desktop_tutorial_zero_owner_rejected (st : ContractState) :
    desktop_tutorialAcceptOwner st 0 = none := by
  simp [desktop_tutorialAcceptOwner]
end LeanVerify
