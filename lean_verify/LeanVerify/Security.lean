import LeanVerify.Invariants
namespace LeanVerify
theorem foray_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : forayMint st amt val = none := by
  simp [forayMint, hLock]

theorem foray_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * forayUnitCostWei) : forayMint st amt val = none := by
  unfold forayMint
  simp [Nat.not_le_of_lt hUnder]

theorem foray_zero_owner_rejected (st : ContractState) :
    forayAcceptOwner st 0 = none := by
  simp [forayAcceptOwner]
end LeanVerify
