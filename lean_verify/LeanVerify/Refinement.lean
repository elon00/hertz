import LeanVerify.Correctness
namespace LeanVerify
def hertzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hertzMint hertzInit 2 (2 * hertzUnitCostWei)).isSome = true := by decide
example : hertzMint { hertzInit with locked := 2 } 1 hertzUnitCostWei = none := by decide
example : hertzAcceptOwner hertzInit 0 = none := by decide
end LeanVerify
