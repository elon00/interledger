import LeanVerify.Invariants
namespace LeanVerify
theorem interledger_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : interledgerMint st amt val = none := by
  simp [interledgerMint, hLock]

theorem interledger_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * interledgerUnitCostWei) : interledgerMint st amt val = none := by
  unfold interledgerMint
  simp [Nat.not_le_of_lt hUnder]

theorem interledger_zero_owner_rejected (st : ContractState) :
    interledgerAcceptOwner st 0 = none := by
  simp [interledgerAcceptOwner]
end LeanVerify
