-- Grounded in pyramidal-neuron-layer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pyramidal_neuron_layerUnitCostWei : Nat := 100000
def pyramidal_neuron_layerMaxCap : Nat := 10000
def pyramidal_neuron_layerDecimals : Nat := 18
inductive PyramidalNeuronLayerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
