import LeanVerify.Transitions
namespace LeanVerify
def wendigo_resource_devourerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wendigo_resource_devourerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
