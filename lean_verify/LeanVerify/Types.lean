-- Grounded in somnia-highspeed-dex-ai (contracts/SOMSOUNDProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_highspeed_dex_aiUnitCostWei : Nat := 100000
def somnia_highspeed_dex_aiMaxCap : Nat := 10000
def somnia_highspeed_dex_aiDecimals : Nat := 9
inductive SomniaHighspeedDexAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
