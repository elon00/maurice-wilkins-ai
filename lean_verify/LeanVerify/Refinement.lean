import LeanVerify.Correctness
namespace LeanVerify
def maurice_wilkins_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (maurice_wilkins_aiDisburse maurice_wilkins_aiInitReserve 7 200).isSome = true := by decide
example : maurice_wilkins_aiDisburse maurice_wilkins_aiInitReserve 9 200 = none := by decide
example : maurice_wilkins_aiDisburse maurice_wilkins_aiInitReserve 7 600 = none := by decide
end LeanVerify
