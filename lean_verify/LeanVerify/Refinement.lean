import LeanVerify.Correctness
namespace LeanVerify
def ledgerx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ledgerx_kitMint ledgerx_kitInit 2 (2 * ledgerx_kitUnitCostWei)).isSome = true := by decide
example : ledgerx_kitMint { ledgerx_kitInit with locked := 2 } 1 ledgerx_kitUnitCostWei = none := by decide
example : ledgerx_kitAcceptOwner ledgerx_kitInit 0 = none := by decide
end LeanVerify
