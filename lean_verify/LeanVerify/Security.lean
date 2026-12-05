import LeanVerify.Invariants
namespace LeanVerify
theorem chaumx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chaumx_runMint st amt val = none := by
  simp [chaumx_runMint, hLock]

theorem chaumx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chaumx_runUnitCostWei) : chaumx_runMint st amt val = none := by
  unfold chaumx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem chaumx_run_zero_owner_rejected (st : ContractState) :
    chaumx_runAcceptOwner st 0 = none := by
  simp [chaumx_runAcceptOwner]
end LeanVerify
