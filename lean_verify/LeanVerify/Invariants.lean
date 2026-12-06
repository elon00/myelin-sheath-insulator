import LeanVerify.Transitions
namespace LeanVerify
def myelin_sheath_insulatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= myelin_sheath_insulatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
