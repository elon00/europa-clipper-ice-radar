import LeanVerify.Invariants
namespace LeanVerify
theorem europa_clipper_ice_radar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : europa_clipper_ice_radarMint st amt val = none := by
  simp [europa_clipper_ice_radarMint, hLock]

theorem europa_clipper_ice_radar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * europa_clipper_ice_radarUnitCostWei) : europa_clipper_ice_radarMint st amt val = none := by
  unfold europa_clipper_ice_radarMint
  simp [Nat.not_le_of_lt hUnder]

theorem europa_clipper_ice_radar_zero_owner_rejected (st : ContractState) :
    europa_clipper_ice_radarAcceptOwner st 0 = none := by
  simp [europa_clipper_ice_radarAcceptOwner]
end LeanVerify
