import LeanVerify.Invariants
namespace LeanVerify
theorem stonez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stonezMint st amt val = none := by
  simp [stonezMint, hLock]

theorem stonez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stonezUnitCostWei) : stonezMint st amt val = none := by
  unfold stonezMint
  simp [Nat.not_le_of_lt hUnder]

theorem stonez_zero_owner_rejected (st : ContractState) :
    stonezAcceptOwner st 0 = none := by
  simp [stonezAcceptOwner]
end LeanVerify
