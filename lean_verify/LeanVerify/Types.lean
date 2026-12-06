-- Grounded in tbillx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tbillx_runUnitCostWei : Nat := 100000
def tbillx_runMaxCap : Nat := 10000
def tbillx_runDecimals : Nat := 18
inductive TbillxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
