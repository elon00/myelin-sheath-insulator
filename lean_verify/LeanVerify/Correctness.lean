import LeanVerify.Security
namespace LeanVerify
theorem myelin_sheath_insulator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : myelin_sheath_insulatorMint st amt val = some st') :
    st'.totalSupply <= myelin_sheath_insulatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold myelin_sheath_insulatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem myelin_sheath_insulator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : myelin_sheath_insulatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold myelin_sheath_insulatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
