import LeanVerify.Security
namespace LeanVerify
theorem pyramidal_neuron_layer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pyramidal_neuron_layerMint st amt val = some st') :
    st'.totalSupply <= pyramidal_neuron_layerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pyramidal_neuron_layerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pyramidal_neuron_layer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pyramidal_neuron_layerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pyramidal_neuron_layerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
