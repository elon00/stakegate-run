import LeanVerify.Invariants
namespace LeanVerify
theorem stakegate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakegate_runMint st amt val = none := by
  simp [stakegate_runMint, hLock]

theorem stakegate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakegate_runUnitCostWei) : stakegate_runMint st amt val = none := by
  unfold stakegate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakegate_run_zero_owner_rejected (st : ContractState) :
    stakegate_runAcceptOwner st 0 = none := by
  simp [stakegate_runAcceptOwner]
end LeanVerify
