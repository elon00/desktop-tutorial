-- Grounded in desktop-tutorial (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def desktop_tutorialUnitCostWei : Nat := 100000
def desktop_tutorialMaxCap : Nat := 10000
def desktop_tutorialDecimals : Nat := 18
inductive DesktopTutorialErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
