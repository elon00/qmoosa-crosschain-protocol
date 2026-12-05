import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_crosschain_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_crosschain_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
