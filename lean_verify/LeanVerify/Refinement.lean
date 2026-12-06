import LeanVerify.Correctness
namespace LeanVerify
def sin_itiro_tomonaga_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (sin_itiro_tomonaga_aiDisburse sin_itiro_tomonaga_aiInitReserve 7 200).isSome = true := by decide
example : sin_itiro_tomonaga_aiDisburse sin_itiro_tomonaga_aiInitReserve 9 200 = none := by decide
example : sin_itiro_tomonaga_aiDisburse sin_itiro_tomonaga_aiInitReserve 7 600 = none := by decide
end LeanVerify
