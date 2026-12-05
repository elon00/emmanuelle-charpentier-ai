import LeanVerify.Correctness
namespace LeanVerify
def emmanuelle_charpentier_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (emmanuelle_charpentier_aiDisburse emmanuelle_charpentier_aiInitReserve 7 200).isSome = true := by decide
example : emmanuelle_charpentier_aiDisburse emmanuelle_charpentier_aiInitReserve 9 200 = none := by decide
example : emmanuelle_charpentier_aiDisburse emmanuelle_charpentier_aiInitReserve 7 600 = none := by decide
end LeanVerify
