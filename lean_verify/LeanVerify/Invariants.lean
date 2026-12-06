import LeanVerify.Transitions
namespace LeanVerify
def un_unsc_peace_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= un_unsc_peace_aiQuotaCap
end LeanVerify
