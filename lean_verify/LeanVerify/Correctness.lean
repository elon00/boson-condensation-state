import LeanVerify.Security
namespace LeanVerify
theorem boson_condensation_state_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : boson_condensation_stateMint st amt val = some st') :
    st'.totalSupply <= boson_condensation_stateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold boson_condensation_stateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem boson_condensation_state_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : boson_condensation_stateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold boson_condensation_stateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
