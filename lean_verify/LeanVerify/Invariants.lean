import LeanVerify.Transitions
namespace LeanVerify
def pyramidal_neuron_layerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pyramidal_neuron_layerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
