import LeanVerify.Invariants
namespace LeanVerify
theorem boson_condensation_state_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : boson_condensation_stateMint st amt val = none := by
  simp [boson_condensation_stateMint, hLock]

theorem boson_condensation_state_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * boson_condensation_stateUnitCostWei) : boson_condensation_stateMint st amt val = none := by
  unfold boson_condensation_stateMint
  simp [Nat.not_le_of_lt hUnder]

theorem boson_condensation_state_zero_owner_rejected (st : ContractState) :
    boson_condensation_stateAcceptOwner st 0 = none := by
  simp [boson_condensation_stateAcceptOwner]
end LeanVerify
