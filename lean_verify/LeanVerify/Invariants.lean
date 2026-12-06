import LeanVerify.Transitions
namespace LeanVerify
def somnia_highspeed_dex_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_highspeed_dex_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
