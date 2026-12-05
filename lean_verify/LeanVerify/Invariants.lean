import LeanVerify.Transitions
namespace LeanVerify
def emmanuelle_charpentier_aiCurvePrice (supply : Nat) : Nat :=
  emmanuelle_charpentier_aiInitialPrice + emmanuelle_charpentier_aiSlope * supply
end LeanVerify
