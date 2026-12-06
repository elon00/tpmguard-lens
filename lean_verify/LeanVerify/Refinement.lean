import LeanVerify.Correctness
namespace LeanVerify
def tpmguard_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tpmguard_lensMint tpmguard_lensInit 2 (2 * tpmguard_lensUnitCostWei)).isSome = true := by decide
example : tpmguard_lensMint { tpmguard_lensInit with locked := 2 } 1 tpmguard_lensUnitCostWei = none := by decide
example : tpmguard_lensAcceptOwner tpmguard_lensInit 0 = none := by decide
end LeanVerify
