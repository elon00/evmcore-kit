import LeanVerify.Invariants
namespace LeanVerify
theorem evmcore_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : evmcore_kitMint st amt val = none := by
  simp [evmcore_kitMint, hLock]

theorem evmcore_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * evmcore_kitUnitCostWei) : evmcore_kitMint st amt val = none := by
  unfold evmcore_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem evmcore_kit_zero_owner_rejected (st : ContractState) :
    evmcore_kitAcceptOwner st 0 = none := by
  simp [evmcore_kitAcceptOwner]
end LeanVerify
