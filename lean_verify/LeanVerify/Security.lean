import LeanVerify.Invariants
namespace LeanVerify
theorem riyal_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : riyalMint st amt val = none := by
  simp [riyalMint, hLock]

theorem riyal_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * riyalUnitCostWei) : riyalMint st amt val = none := by
  unfold riyalMint
  simp [Nat.not_le_of_lt hUnder]

theorem riyal_zero_owner_rejected (st : ContractState) :
    riyalAcceptOwner st 0 = none := by
  simp [riyalAcceptOwner]
end LeanVerify
