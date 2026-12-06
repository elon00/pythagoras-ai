import LeanVerify.Invariants
namespace LeanVerify
theorem pythagoras_ai_curve_price_nonzero (supply : Nat) :
    pythagoras_aiCurvePrice supply > 0 := by
  unfold pythagoras_aiCurvePrice pythagoras_aiInitialPrice
  omega

theorem pythagoras_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : pythagoras_aiDisburse st caller amt = none := by
  simp [pythagoras_aiDisburse, hAuth]

theorem pythagoras_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : pythagoras_aiDisburse st caller amt = none := by
  unfold pythagoras_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
