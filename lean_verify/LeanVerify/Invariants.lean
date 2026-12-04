import LeanVerify.Transitions
namespace LeanVerify
def html_css_w3schoolsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= html_css_w3schoolsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
