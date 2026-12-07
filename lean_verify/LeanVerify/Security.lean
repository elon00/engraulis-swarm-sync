import LeanVerify.Invariants
namespace LeanVerify
theorem engraulis_swarm_sync_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : engraulis_swarm_syncMint st amt val = none := by
  simp [engraulis_swarm_syncMint, hLock]

theorem engraulis_swarm_sync_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * engraulis_swarm_syncUnitCostWei) : engraulis_swarm_syncMint st amt val = none := by
  unfold engraulis_swarm_syncMint
  simp [Nat.not_le_of_lt hUnder]

theorem engraulis_swarm_sync_zero_owner_rejected (st : ContractState) :
    engraulis_swarm_syncAcceptOwner st 0 = none := by
  simp [engraulis_swarm_syncAcceptOwner]
end LeanVerify
