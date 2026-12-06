import LeanVerify.Invariants
namespace LeanVerify
theorem parmanuchain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : parmanuchain_aiExecute st n c sig = none := by
  simp [parmanuchain_aiExecute, hP]

theorem parmanuchain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    parmanuchain_aiExecute st n c false = none := by
  simp [parmanuchain_aiExecute]

theorem parmanuchain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : parmanuchain_aiExecute st n c sig = none := by
  unfold parmanuchain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
