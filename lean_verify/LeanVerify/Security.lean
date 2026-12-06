import LeanVerify.Invariants
namespace LeanVerify
theorem wendigo_resource_devourer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wendigo_resource_devourerMint st amt val = none := by
  simp [wendigo_resource_devourerMint, hLock]

theorem wendigo_resource_devourer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wendigo_resource_devourerUnitCostWei) : wendigo_resource_devourerMint st amt val = none := by
  unfold wendigo_resource_devourerMint
  simp [Nat.not_le_of_lt hUnder]

theorem wendigo_resource_devourer_zero_owner_rejected (st : ContractState) :
    wendigo_resource_devourerAcceptOwner st 0 = none := by
  simp [wendigo_resource_devourerAcceptOwner]
end LeanVerify
