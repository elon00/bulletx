import LeanVerify.Invariants
namespace LeanVerify
theorem bulletx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bulletxMint st amt val = none := by
  simp [bulletxMint, hLock]

theorem bulletx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bulletxUnitCostWei) : bulletxMint st amt val = none := by
  unfold bulletxMint
  simp [Nat.not_le_of_lt hUnder]

theorem bulletx_zero_owner_rejected (st : ContractState) :
    bulletxAcceptOwner st 0 = none := by
  simp [bulletxAcceptOwner]
end LeanVerify
