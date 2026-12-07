-- Grounded in myelin-sheath-insulator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def myelin_sheath_insulatorUnitCostWei : Nat := 100000
def myelin_sheath_insulatorMaxCap : Nat := 10000
def myelin_sheath_insulatorDecimals : Nat := 18
inductive MyelinSheathInsulatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
