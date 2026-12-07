import LeanVerify.Security
namespace LeanVerify
theorem europa_clipper_ice_radar_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : europa_clipper_ice_radarMint st amt val = some st') :
    st'.totalSupply <= europa_clipper_ice_radarMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold europa_clipper_ice_radarMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem europa_clipper_ice_radar_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : europa_clipper_ice_radarMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold europa_clipper_ice_radarMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
