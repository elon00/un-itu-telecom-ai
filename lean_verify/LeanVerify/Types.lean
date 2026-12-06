-- Grounded in un-itu-telecom-ai (src/lib.rs, qmoosa_runtime/ai.py, qmoosa_runtime/chain.py, qmoosa_runtime/deployment.py)
namespace LeanVerify
def un_itu_telecom_aiQuotaCap : Nat := 10000
def un_itu_telecom_aiEpochUnit : Nat := 100000
inductive UnItuTelecomAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
