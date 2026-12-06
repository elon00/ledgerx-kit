import LeanVerify.Invariants
namespace LeanVerify
theorem ledgerx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ledgerx_kitMint st amt val = none := by
  simp [ledgerx_kitMint, hLock]

theorem ledgerx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ledgerx_kitUnitCostWei) : ledgerx_kitMint st amt val = none := by
  unfold ledgerx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem ledgerx_kit_zero_owner_rejected (st : ContractState) :
    ledgerx_kitAcceptOwner st 0 = none := by
  simp [ledgerx_kitAcceptOwner]
end LeanVerify
