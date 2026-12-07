import LeanVerify.Correctness
namespace LeanVerify
def myelin_sheath_insulatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (myelin_sheath_insulatorMint myelin_sheath_insulatorInit 2 (2 * myelin_sheath_insulatorUnitCostWei)).isSome = true := by decide
example : myelin_sheath_insulatorMint { myelin_sheath_insulatorInit with locked := 2 } 1 myelin_sheath_insulatorUnitCostWei = none := by decide
example : myelin_sheath_insulatorAcceptOwner myelin_sheath_insulatorInit 0 = none := by decide
end LeanVerify
