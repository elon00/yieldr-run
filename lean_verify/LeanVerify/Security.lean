import LeanVerify.Invariants
namespace LeanVerify
theorem yieldr_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yieldr_runMint st amt val = none := by
  simp [yieldr_runMint, hLock]

theorem yieldr_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yieldr_runUnitCostWei) : yieldr_runMint st amt val = none := by
  unfold yieldr_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem yieldr_run_zero_owner_rejected (st : ContractState) :
    yieldr_runAcceptOwner st 0 = none := by
  simp [yieldr_runAcceptOwner]
end LeanVerify
