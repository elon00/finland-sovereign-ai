import LeanVerify.Transitions
namespace LeanVerify
def finland_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= finland_sovereign_aiQuotaCap
end LeanVerify
