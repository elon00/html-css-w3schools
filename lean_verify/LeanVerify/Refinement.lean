import LeanVerify.Correctness
namespace LeanVerify
def html_css_w3schoolsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (html_css_w3schoolsMint html_css_w3schoolsInit 2 (2 * html_css_w3schoolsUnitCostWei)).isSome = true := by decide
example : html_css_w3schoolsMint { html_css_w3schoolsInit with locked := 2 } 1 html_css_w3schoolsUnitCostWei = none := by decide
example : html_css_w3schoolsAcceptOwner html_css_w3schoolsInit 0 = none := by decide
end LeanVerify
