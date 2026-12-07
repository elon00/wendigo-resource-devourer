import LeanVerify.Security
namespace LeanVerify
theorem wendigo_resource_devourer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wendigo_resource_devourerMint st amt val = some st') :
    st'.totalSupply <= wendigo_resource_devourerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wendigo_resource_devourerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wendigo_resource_devourer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wendigo_resource_devourerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wendigo_resource_devourerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
