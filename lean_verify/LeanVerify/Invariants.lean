import LeanVerify.Transitions
namespace LeanVerify
def engraulis_swarm_syncSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= engraulis_swarm_syncMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
