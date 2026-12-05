import LeanVerify.Correctness
namespace LeanVerify
def evmcore_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evmcore_kitMint evmcore_kitInit 2 (2 * evmcore_kitUnitCostWei)).isSome = true := by decide
example : evmcore_kitMint { evmcore_kitInit with locked := 2 } 1 evmcore_kitUnitCostWei = none := by decide
example : evmcore_kitAcceptOwner evmcore_kitInit 0 = none := by decide
end LeanVerify
