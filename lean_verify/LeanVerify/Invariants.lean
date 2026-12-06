import LeanVerify.Transitions
namespace LeanVerify
def nepal_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= nepal_sovereign_aiQuotaCap
end LeanVerify
