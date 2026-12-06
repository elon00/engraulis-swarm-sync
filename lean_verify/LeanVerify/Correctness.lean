import LeanVerify.Security
namespace LeanVerify
theorem engraulis_swarm_sync_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : engraulis_swarm_syncMint st amt val = some st') :
    st'.totalSupply <= engraulis_swarm_syncMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold engraulis_swarm_syncMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem engraulis_swarm_sync_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : engraulis_swarm_syncMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold engraulis_swarm_syncMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
