import LeanVerify.Correctness
namespace LeanVerify
def wendigo_resource_devourerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wendigo_resource_devourerMint wendigo_resource_devourerInit 2 (2 * wendigo_resource_devourerUnitCostWei)).isSome = true := by decide
example : wendigo_resource_devourerMint { wendigo_resource_devourerInit with locked := 2 } 1 wendigo_resource_devourerUnitCostWei = none := by decide
example : wendigo_resource_devourerAcceptOwner wendigo_resource_devourerInit 0 = none := by decide
end LeanVerify
