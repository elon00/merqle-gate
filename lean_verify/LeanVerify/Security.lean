import LeanVerify.Invariants
namespace LeanVerify
theorem merqle_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : merqle_gateMint st amt val = none := by
  simp [merqle_gateMint, hLock]

theorem merqle_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * merqle_gateUnitCostWei) : merqle_gateMint st amt val = none := by
  unfold merqle_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem merqle_gate_zero_owner_rejected (st : ContractState) :
    merqle_gateAcceptOwner st 0 = none := by
  simp [merqle_gateAcceptOwner]
end LeanVerify
