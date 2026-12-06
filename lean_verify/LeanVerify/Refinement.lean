import LeanVerify.Correctness
namespace LeanVerify
def pyramidal_neuron_layerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pyramidal_neuron_layerMint pyramidal_neuron_layerInit 2 (2 * pyramidal_neuron_layerUnitCostWei)).isSome = true := by decide
example : pyramidal_neuron_layerMint { pyramidal_neuron_layerInit with locked := 2 } 1 pyramidal_neuron_layerUnitCostWei = none := by decide
example : pyramidal_neuron_layerAcceptOwner pyramidal_neuron_layerInit 0 = none := by decide
end LeanVerify
