-- Grounded in parmanuchain-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def parmanuchain_aiQuotaCap : Nat := 10000
def parmanuchain_aiEpochUnit : Nat := 100000
inductive ParmanuchainAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
