-- Grounded in europa-clipper-ice-radar (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def europa_clipper_ice_radarUnitCostWei : Nat := 100000
def europa_clipper_ice_radarMaxCap : Nat := 10000
def europa_clipper_ice_radarDecimals : Nat := 18
inductive EuropaClipperIceRadarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
