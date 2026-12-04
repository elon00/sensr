import LeanVerify.Invariants
namespace LeanVerify
theorem sensr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sensrMint st amt val = none := by
  simp [sensrMint, hLock]

theorem sensr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sensrUnitCostWei) : sensrMint st amt val = none := by
  unfold sensrMint
  simp [Nat.not_le_of_lt hUnder]

theorem sensr_zero_owner_rejected (st : ContractState) :
    sensrAcceptOwner st 0 = none := by
  simp [sensrAcceptOwner]
end LeanVerify
