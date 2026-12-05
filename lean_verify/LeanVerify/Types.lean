-- Grounded in evmcore-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def evmcore_kitUnitCostWei : Nat := 100000
def evmcore_kitMaxCap : Nat := 10000
def evmcore_kitDecimals : Nat := 18
inductive EvmcoreKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
