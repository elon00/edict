import LeanVerify.Invariants
namespace LeanVerify
theorem edict_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : edictMint st amt val = none := by
  simp [edictMint, hLock]

theorem edict_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * edictUnitCostWei) : edictMint st amt val = none := by
  unfold edictMint
  simp [Nat.not_le_of_lt hUnder]

theorem edict_zero_owner_rejected (st : ContractState) :
    edictAcceptOwner st 0 = none := by
  simp [edictAcceptOwner]
end LeanVerify
