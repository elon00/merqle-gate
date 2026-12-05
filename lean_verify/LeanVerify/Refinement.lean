import LeanVerify.Correctness
namespace LeanVerify
def merqle_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (merqle_gateMint merqle_gateInit 2 (2 * merqle_gateUnitCostWei)).isSome = true := by decide
example : merqle_gateMint { merqle_gateInit with locked := 2 } 1 merqle_gateUnitCostWei = none := by decide
example : merqle_gateAcceptOwner merqle_gateInit 0 = none := by decide
end LeanVerify
