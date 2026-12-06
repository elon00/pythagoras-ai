import LeanVerify.Transitions
namespace LeanVerify
def pythagoras_aiCurvePrice (supply : Nat) : Nat :=
  pythagoras_aiInitialPrice + pythagoras_aiSlope * supply
end LeanVerify
