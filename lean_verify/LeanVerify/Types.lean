-- Grounded in edict (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def edictUnitCostWei : Nat := 1
def edictMaxCap : Nat := 10000
def edictDecimals : Nat := 9
inductive EdictErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
