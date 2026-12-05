import LeanVerify.Transitions
namespace LeanVerify
def evmcore_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evmcore_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
