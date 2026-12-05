import LeanVerify.Correctness
namespace LeanVerify
def pythagoras_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (pythagoras_aiDisburse pythagoras_aiInitReserve 7 200).isSome = true := by decide
example : pythagoras_aiDisburse pythagoras_aiInitReserve 9 200 = none := by decide
example : pythagoras_aiDisburse pythagoras_aiInitReserve 7 600 = none := by decide
end LeanVerify
