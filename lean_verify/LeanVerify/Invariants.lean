import LeanVerify.Transitions
namespace LeanVerify
def boson_condensation_stateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= boson_condensation_stateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
