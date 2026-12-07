import LeanVerify.Invariants
namespace LeanVerify
theorem nepal_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : nepal_sovereign_aiExecute st n c sig = none := by
  simp [nepal_sovereign_aiExecute, hP]

theorem nepal_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    nepal_sovereign_aiExecute st n c false = none := by
  simp [nepal_sovereign_aiExecute]

theorem nepal_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : nepal_sovereign_aiExecute st n c sig = none := by
  unfold nepal_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
