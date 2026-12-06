import LeanVerify.Correctness
namespace LeanVerify
def somnia_highspeed_dex_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_highspeed_dex_aiMint somnia_highspeed_dex_aiInit 2 (2 * somnia_highspeed_dex_aiUnitCostWei)).isSome = true := by decide
example : somnia_highspeed_dex_aiMint { somnia_highspeed_dex_aiInit with locked := 2 } 1 somnia_highspeed_dex_aiUnitCostWei = none := by decide
example : somnia_highspeed_dex_aiAcceptOwner somnia_highspeed_dex_aiInit 0 = none := by decide
end LeanVerify
