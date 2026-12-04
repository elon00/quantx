import LeanVerify.Invariants
namespace LeanVerify
theorem quantx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantxMint st amt val = none := by
  simp [quantxMint, hLock]

theorem quantx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantxUnitCostWei) : quantxMint st amt val = none := by
  unfold quantxMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantx_zero_owner_rejected (st : ContractState) :
    quantxAcceptOwner st 0 = none := by
  simp [quantxAcceptOwner]
end LeanVerify
