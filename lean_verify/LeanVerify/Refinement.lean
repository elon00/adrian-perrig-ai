import LeanVerify.Correctness
namespace LeanVerify
def adrian_perrig_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (adrian_perrig_aiMint adrian_perrig_aiInit 2 (2 * adrian_perrig_aiUnitCostWei)).isSome = true := by decide
example : adrian_perrig_aiMint { adrian_perrig_aiInit with locked := 2 } 1 adrian_perrig_aiUnitCostWei = none := by decide
example : adrian_perrig_aiAcceptOwner adrian_perrig_aiInit 0 = none := by decide
end LeanVerify
