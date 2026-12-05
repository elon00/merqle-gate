import LeanVerify.Transitions
namespace LeanVerify
def merqle_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= merqle_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
