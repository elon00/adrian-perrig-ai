-- Grounded in adrian-perrig-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def adrian_perrig_aiUnitCostWei : Nat := 1
def adrian_perrig_aiMaxCap : Nat := 10000
def adrian_perrig_aiDecimals : Nat := 9
inductive AdrianPerrigAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
