import LeanVerify.Invariants
namespace LeanVerify
theorem finland_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : finland_sovereign_aiExecute st n c sig = none := by
  simp [finland_sovereign_aiExecute, hP]

theorem finland_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    finland_sovereign_aiExecute st n c false = none := by
  simp [finland_sovereign_aiExecute]

theorem finland_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : finland_sovereign_aiExecute st n c sig = none := by
  unfold finland_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
