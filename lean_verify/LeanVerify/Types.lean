-- Grounded in wendigo-resource-devourer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wendigo_resource_devourerUnitCostWei : Nat := 100000
def wendigo_resource_devourerMaxCap : Nat := 10000
def wendigo_resource_devourerDecimals : Nat := 18
inductive WendigoResourceDevourerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
