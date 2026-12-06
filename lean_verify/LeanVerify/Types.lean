-- Grounded in veribuild-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veribuild_runUnitCostWei : Nat := 100000
def veribuild_runMaxCap : Nat := 10000
def veribuild_runDecimals : Nat := 18
inductive VeribuildRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
