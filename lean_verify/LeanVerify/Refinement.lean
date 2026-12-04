import LeanVerify.Correctness
namespace LeanVerify
def riyalInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (riyalMint riyalInit 2 (2 * riyalUnitCostWei)).isSome = true := by decide
example : riyalMint { riyalInit with locked := 2 } 1 riyalUnitCostWei = none := by decide
example : riyalAcceptOwner riyalInit 0 = none := by decide
end LeanVerify
