import LeanVerify.Correctness
namespace LeanVerify
def engraulis_swarm_syncInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (engraulis_swarm_syncMint engraulis_swarm_syncInit 2 (2 * engraulis_swarm_syncUnitCostWei)).isSome = true := by decide
example : engraulis_swarm_syncMint { engraulis_swarm_syncInit with locked := 2 } 1 engraulis_swarm_syncUnitCostWei = none := by decide
example : engraulis_swarm_syncAcceptOwner engraulis_swarm_syncInit 0 = none := by decide
end LeanVerify
