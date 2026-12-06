import LeanVerify.Correctness
namespace LeanVerify
def parmanuchain_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (parmanuchain_aiExecute parmanuchain_aiInitNode 101 5 true).isSome = true := by decide
example : parmanuchain_aiExecute parmanuchain_aiInitNode 101 5 false = none := by decide
example : parmanuchain_aiExecute { parmanuchain_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
