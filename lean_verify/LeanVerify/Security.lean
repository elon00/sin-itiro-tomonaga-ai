import LeanVerify.Invariants
namespace LeanVerify
theorem sin_itiro_tomonaga_ai_curve_price_nonzero (supply : Nat) :
    sin_itiro_tomonaga_aiCurvePrice supply > 0 := by
  unfold sin_itiro_tomonaga_aiCurvePrice sin_itiro_tomonaga_aiInitialPrice
  omega

theorem sin_itiro_tomonaga_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : sin_itiro_tomonaga_aiDisburse st caller amt = none := by
  simp [sin_itiro_tomonaga_aiDisburse, hAuth]

theorem sin_itiro_tomonaga_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : sin_itiro_tomonaga_aiDisburse st caller amt = none := by
  unfold sin_itiro_tomonaga_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
