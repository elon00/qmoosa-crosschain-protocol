import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_crosschain_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_crosschain_protocolMint st amt val = none := by
  simp [qmoosa_crosschain_protocolMint, hLock]

theorem qmoosa_crosschain_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_crosschain_protocolUnitCostWei) : qmoosa_crosschain_protocolMint st amt val = none := by
  unfold qmoosa_crosschain_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_crosschain_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_crosschain_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_crosschain_protocolAcceptOwner]
end LeanVerify
