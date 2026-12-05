import LeanVerify.Invariants
namespace LeanVerify
theorem hideki_yukawa_ai_curve_price_nonzero (supply : Nat) :
    hideki_yukawa_aiCurvePrice supply > 0 := by
  unfold hideki_yukawa_aiCurvePrice hideki_yukawa_aiInitialPrice
  omega

theorem hideki_yukawa_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : hideki_yukawa_aiDisburse st caller amt = none := by
  simp [hideki_yukawa_aiDisburse, hAuth]

theorem hideki_yukawa_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : hideki_yukawa_aiDisburse st caller amt = none := by
  unfold hideki_yukawa_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
