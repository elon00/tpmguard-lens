import LeanVerify.Invariants
namespace LeanVerify
theorem tpmguard_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tpmguard_lensMint st amt val = none := by
  simp [tpmguard_lensMint, hLock]

theorem tpmguard_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tpmguard_lensUnitCostWei) : tpmguard_lensMint st amt val = none := by
  unfold tpmguard_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem tpmguard_lens_zero_owner_rejected (st : ContractState) :
    tpmguard_lensAcceptOwner st 0 = none := by
  simp [tpmguard_lensAcceptOwner]
end LeanVerify
