-- Grounded in boson-condensation-state (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def boson_condensation_stateUnitCostWei : Nat := 100000
def boson_condensation_stateMaxCap : Nat := 10000
def boson_condensation_stateDecimals : Nat := 18
inductive BosonCondensationStateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
