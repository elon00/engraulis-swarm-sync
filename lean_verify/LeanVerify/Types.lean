-- Grounded in engraulis-swarm-sync (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def engraulis_swarm_syncUnitCostWei : Nat := 100000
def engraulis_swarm_syncMaxCap : Nat := 10000
def engraulis_swarm_syncDecimals : Nat := 18
inductive EngraulisSwarmSyncErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
