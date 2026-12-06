import LeanVerify.Transitions
namespace LeanVerify
def sin_itiro_tomonaga_aiCurvePrice (supply : Nat) : Nat :=
  sin_itiro_tomonaga_aiInitialPrice + sin_itiro_tomonaga_aiSlope * supply
end LeanVerify
