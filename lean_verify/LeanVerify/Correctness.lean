import LeanVerify.Security
namespace LeanVerify
theorem html_css_w3schools_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : html_css_w3schoolsMint st amt val = some st') :
    st'.totalSupply <= html_css_w3schoolsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold html_css_w3schoolsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem html_css_w3schools_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : html_css_w3schoolsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold html_css_w3schoolsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
