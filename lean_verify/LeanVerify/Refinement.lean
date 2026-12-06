import LeanVerify.Correctness
namespace LeanVerify
def yieldr_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yieldr_runMint yieldr_runInit 2 (2 * yieldr_runUnitCostWei)).isSome = true := by decide
example : yieldr_runMint { yieldr_runInit with locked := 2 } 1 yieldr_runUnitCostWei = none := by decide
example : yieldr_runAcceptOwner yieldr_runInit 0 = none := by decide
end LeanVerify
