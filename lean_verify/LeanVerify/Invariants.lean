import LeanVerify.Transitions
namespace LeanVerify
def maurice_wilkins_aiCurvePrice (supply : Nat) : Nat :=
  maurice_wilkins_aiInitialPrice + maurice_wilkins_aiSlope * supply
end LeanVerify
