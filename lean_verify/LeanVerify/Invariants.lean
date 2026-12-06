import LeanVerify.Transitions
namespace LeanVerify
def tpmguard_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tpmguard_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
