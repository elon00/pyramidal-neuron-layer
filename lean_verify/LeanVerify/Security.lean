import LeanVerify.Invariants
namespace LeanVerify
theorem pyramidal_neuron_layer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pyramidal_neuron_layerMint st amt val = none := by
  simp [pyramidal_neuron_layerMint, hLock]

theorem pyramidal_neuron_layer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pyramidal_neuron_layerUnitCostWei) : pyramidal_neuron_layerMint st amt val = none := by
  unfold pyramidal_neuron_layerMint
  simp [Nat.not_le_of_lt hUnder]

theorem pyramidal_neuron_layer_zero_owner_rejected (st : ContractState) :
    pyramidal_neuron_layerAcceptOwner st 0 = none := by
  simp [pyramidal_neuron_layerAcceptOwner]
end LeanVerify
