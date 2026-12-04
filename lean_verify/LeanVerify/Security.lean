import LeanVerify.Invariants
namespace LeanVerify
theorem html_css_w3schools_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : html_css_w3schoolsMint st amt val = none := by
  simp [html_css_w3schoolsMint, hLock]

theorem html_css_w3schools_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * html_css_w3schoolsUnitCostWei) : html_css_w3schoolsMint st amt val = none := by
  unfold html_css_w3schoolsMint
  simp [Nat.not_le_of_lt hUnder]

theorem html_css_w3schools_zero_owner_rejected (st : ContractState) :
    html_css_w3schoolsAcceptOwner st 0 = none := by
  simp [html_css_w3schoolsAcceptOwner]
end LeanVerify
