import LeanVerify.Correctness
namespace LeanVerify
def boson_condensation_stateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (boson_condensation_stateMint boson_condensation_stateInit 2 (2 * boson_condensation_stateUnitCostWei)).isSome = true := by decide
example : boson_condensation_stateMint { boson_condensation_stateInit with locked := 2 } 1 boson_condensation_stateUnitCostWei = none := by decide
example : boson_condensation_stateAcceptOwner boson_condensation_stateInit 0 = none := by decide
end LeanVerify
