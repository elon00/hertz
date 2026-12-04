import LeanVerify.Invariants
namespace LeanVerify
theorem hertz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hertzMint st amt val = none := by
  simp [hertzMint, hLock]

theorem hertz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hertzUnitCostWei) : hertzMint st amt val = none := by
  unfold hertzMint
  simp [Nat.not_le_of_lt hUnder]

theorem hertz_zero_owner_rejected (st : ContractState) :
    hertzAcceptOwner st 0 = none := by
  simp [hertzAcceptOwner]
end LeanVerify
