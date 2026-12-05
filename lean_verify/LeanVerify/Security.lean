import LeanVerify.Invariants
namespace LeanVerify
theorem maurice_wilkins_ai_curve_price_nonzero (supply : Nat) :
    maurice_wilkins_aiCurvePrice supply > 0 := by
  unfold maurice_wilkins_aiCurvePrice maurice_wilkins_aiInitialPrice
  omega

theorem maurice_wilkins_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : maurice_wilkins_aiDisburse st caller amt = none := by
  simp [maurice_wilkins_aiDisburse, hAuth]

theorem maurice_wilkins_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : maurice_wilkins_aiDisburse st caller amt = none := by
  unfold maurice_wilkins_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
