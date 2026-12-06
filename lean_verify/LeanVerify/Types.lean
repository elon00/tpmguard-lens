-- Grounded in tpmguard-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tpmguard_lensUnitCostWei : Nat := 100000
def tpmguard_lensMaxCap : Nat := 10000
def tpmguard_lensDecimals : Nat := 18
inductive TpmguardLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
