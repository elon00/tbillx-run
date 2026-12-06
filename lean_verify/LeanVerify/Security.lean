import LeanVerify.Invariants
namespace LeanVerify
theorem tbillx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tbillx_runMint st amt val = none := by
  simp [tbillx_runMint, hLock]

theorem tbillx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tbillx_runUnitCostWei) : tbillx_runMint st amt val = none := by
  unfold tbillx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem tbillx_run_zero_owner_rejected (st : ContractState) :
    tbillx_runAcceptOwner st 0 = none := by
  simp [tbillx_runAcceptOwner]
end LeanVerify
