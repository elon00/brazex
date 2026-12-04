import LeanVerify.Invariants
namespace LeanVerify
theorem brazex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : brazexMint st amt val = none := by
  simp [brazexMint, hLock]

theorem brazex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * brazexUnitCostWei) : brazexMint st amt val = none := by
  unfold brazexMint
  simp [Nat.not_le_of_lt hUnder]

theorem brazex_zero_owner_rejected (st : ContractState) :
    brazexAcceptOwner st 0 = none := by
  simp [brazexAcceptOwner]
end LeanVerify
