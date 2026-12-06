import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_highspeed_dex_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_highspeed_dex_aiMint st amt val = none := by
  simp [somnia_highspeed_dex_aiMint, hLock]

theorem somnia_highspeed_dex_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_highspeed_dex_aiUnitCostWei) : somnia_highspeed_dex_aiMint st amt val = none := by
  unfold somnia_highspeed_dex_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_highspeed_dex_ai_zero_owner_rejected (st : ContractState) :
    somnia_highspeed_dex_aiAcceptOwner st 0 = none := by
  simp [somnia_highspeed_dex_aiAcceptOwner]
end LeanVerify
