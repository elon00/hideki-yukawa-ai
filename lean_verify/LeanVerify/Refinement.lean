import LeanVerify.Correctness
namespace LeanVerify
def hideki_yukawa_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (hideki_yukawa_aiDisburse hideki_yukawa_aiInitReserve 7 200).isSome = true := by decide
example : hideki_yukawa_aiDisburse hideki_yukawa_aiInitReserve 9 200 = none := by decide
example : hideki_yukawa_aiDisburse hideki_yukawa_aiInitReserve 7 600 = none := by decide
end LeanVerify
