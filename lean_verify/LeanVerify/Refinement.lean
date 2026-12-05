import LeanVerify.Correctness
namespace LeanVerify
def nanopay_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nanopay_runMint nanopay_runInit 2 (2 * nanopay_runUnitCostWei)).isSome = true := by decide
example : nanopay_runMint { nanopay_runInit with locked := 2 } 1 nanopay_runUnitCostWei = none := by decide
example : nanopay_runAcceptOwner nanopay_runInit 0 = none := by decide
end LeanVerify
