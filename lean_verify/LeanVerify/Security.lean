import LeanVerify.Invariants
namespace LeanVerify
theorem craftx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : craftx_lensMint st amt val = none := by
  simp [craftx_lensMint, hLock]

theorem craftx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * craftx_lensUnitCostWei) : craftx_lensMint st amt val = none := by
  unfold craftx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem craftx_lens_zero_owner_rejected (st : ContractState) :
    craftx_lensAcceptOwner st 0 = none := by
  simp [craftx_lensAcceptOwner]
end LeanVerify
