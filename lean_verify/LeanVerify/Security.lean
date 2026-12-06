import LeanVerify.Invariants
namespace LeanVerify
theorem veribuild_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veribuild_runMint st amt val = none := by
  simp [veribuild_runMint, hLock]

theorem veribuild_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veribuild_runUnitCostWei) : veribuild_runMint st amt val = none := by
  unfold veribuild_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem veribuild_run_zero_owner_rejected (st : ContractState) :
    veribuild_runAcceptOwner st 0 = none := by
  simp [veribuild_runAcceptOwner]
end LeanVerify
