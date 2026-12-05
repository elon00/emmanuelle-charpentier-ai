import LeanVerify.Invariants
namespace LeanVerify
theorem emmanuelle_charpentier_ai_curve_price_nonzero (supply : Nat) :
    emmanuelle_charpentier_aiCurvePrice supply > 0 := by
  unfold emmanuelle_charpentier_aiCurvePrice emmanuelle_charpentier_aiInitialPrice
  omega

theorem emmanuelle_charpentier_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : emmanuelle_charpentier_aiDisburse st caller amt = none := by
  simp [emmanuelle_charpentier_aiDisburse, hAuth]

theorem emmanuelle_charpentier_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : emmanuelle_charpentier_aiDisburse st caller amt = none := by
  unfold emmanuelle_charpentier_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
