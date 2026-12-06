import LeanVerify.Correctness
namespace LeanVerify
def europa_clipper_ice_radarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (europa_clipper_ice_radarMint europa_clipper_ice_radarInit 2 (2 * europa_clipper_ice_radarUnitCostWei)).isSome = true := by decide
example : europa_clipper_ice_radarMint { europa_clipper_ice_radarInit with locked := 2 } 1 europa_clipper_ice_radarUnitCostWei = none := by decide
example : europa_clipper_ice_radarAcceptOwner europa_clipper_ice_radarInit 0 = none := by decide
end LeanVerify
