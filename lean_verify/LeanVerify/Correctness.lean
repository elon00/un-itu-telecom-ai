import LeanVerify.Security
namespace LeanVerify
theorem un_itu_telecom_ai_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : un_itu_telecom_aiExecute st n c sig = some st') :
    un_itu_telecom_aiWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold un_itu_telecom_aiExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
