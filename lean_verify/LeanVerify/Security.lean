import LeanVerify.Invariants
namespace LeanVerify
theorem myelin_sheath_insulator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : myelin_sheath_insulatorMint st amt val = none := by
  simp [myelin_sheath_insulatorMint, hLock]

theorem myelin_sheath_insulator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * myelin_sheath_insulatorUnitCostWei) : myelin_sheath_insulatorMint st amt val = none := by
  unfold myelin_sheath_insulatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem myelin_sheath_insulator_zero_owner_rejected (st : ContractState) :
    myelin_sheath_insulatorAcceptOwner st 0 = none := by
  simp [myelin_sheath_insulatorAcceptOwner]
end LeanVerify
