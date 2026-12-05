import LeanVerify.Invariants
namespace LeanVerify
theorem nanopay_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nanopay_runMint st amt val = none := by
  simp [nanopay_runMint, hLock]

theorem nanopay_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nanopay_runUnitCostWei) : nanopay_runMint st amt val = none := by
  unfold nanopay_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem nanopay_run_zero_owner_rejected (st : ContractState) :
    nanopay_runAcceptOwner st 0 = none := by
  simp [nanopay_runAcceptOwner]
end LeanVerify
