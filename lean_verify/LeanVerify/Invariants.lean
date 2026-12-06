import LeanVerify.Transitions
namespace LeanVerify
def europa_clipper_ice_radarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= europa_clipper_ice_radarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
