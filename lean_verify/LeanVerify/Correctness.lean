import LeanVerify.Security
namespace LeanVerify
theorem stakegate_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : stakegate_runMint st amt val = some st') :
    st'.totalSupply <= stakegate_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold stakegate_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem stakegate_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : stakegate_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold stakegate_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
