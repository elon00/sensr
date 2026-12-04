import LeanVerify.Correctness
namespace LeanVerify
def sensrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sensrMint sensrInit 2 (2 * sensrUnitCostWei)).isSome = true := by decide
example : sensrMint { sensrInit with locked := 2 } 1 sensrUnitCostWei = none := by decide
example : sensrAcceptOwner sensrInit 0 = none := by decide
end LeanVerify
