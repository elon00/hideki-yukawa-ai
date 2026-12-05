import LeanVerify.Transitions
namespace LeanVerify
def hideki_yukawa_aiCurvePrice (supply : Nat) : Nat :=
  hideki_yukawa_aiInitialPrice + hideki_yukawa_aiSlope * supply
end LeanVerify
