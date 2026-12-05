import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_crosschain_protocolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_crosschain_protocolMint qmoosa_crosschain_protocolInit 2 (2 * qmoosa_crosschain_protocolUnitCostWei)).isSome = true := by decide
example : qmoosa_crosschain_protocolMint { qmoosa_crosschain_protocolInit with locked := 2 } 1 qmoosa_crosschain_protocolUnitCostWei = none := by decide
example : qmoosa_crosschain_protocolAcceptOwner qmoosa_crosschain_protocolInit 0 = none := by decide
end LeanVerify
