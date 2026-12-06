import LeanVerify.Invariants
namespace LeanVerify
theorem un_unsc_peace_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : un_unsc_peace_aiExecute st n c sig = none := by
  simp [un_unsc_peace_aiExecute, hP]

theorem un_unsc_peace_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    un_unsc_peace_aiExecute st n c false = none := by
  simp [un_unsc_peace_aiExecute]

theorem un_unsc_peace_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : un_unsc_peace_aiExecute st n c sig = none := by
  unfold un_unsc_peace_aiExecute
  rw [hSeen]
  simp
end LeanVerify
