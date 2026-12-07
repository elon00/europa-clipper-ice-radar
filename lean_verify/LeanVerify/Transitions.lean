import LeanVerify.State
namespace LeanVerify
def europa_clipper_ice_radarMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * europa_clipper_ice_radarUnitCostWei then none
  else if st.totalSupply + amount > europa_clipper_ice_radarMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def europa_clipper_ice_radarAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
