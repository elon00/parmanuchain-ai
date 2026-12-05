import LeanVerify.Transitions
namespace LeanVerify
def parmanuchain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= parmanuchain_aiQuotaCap
end LeanVerify
