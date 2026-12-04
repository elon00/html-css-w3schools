-- Grounded in html-css-w3schools (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def html_css_w3schoolsUnitCostWei : Nat := 100000
def html_css_w3schoolsMaxCap : Nat := 10000
def html_css_w3schoolsDecimals : Nat := 18
inductive HtmlCssW3SchoolsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
