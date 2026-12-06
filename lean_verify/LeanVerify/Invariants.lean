import LeanVerify.Transitions
namespace LeanVerify
def ledgerx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ledgerx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
