import LeanVerify.Transitions
namespace LeanVerify
def craftx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= craftx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
