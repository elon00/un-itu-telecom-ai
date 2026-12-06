import LeanVerify.Transitions
namespace LeanVerify
def un_itu_telecom_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= un_itu_telecom_aiQuotaCap
end LeanVerify
