-- Grounded in ledgerx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ledgerx_kitUnitCostWei : Nat := 100000
def ledgerx_kitMaxCap : Nat := 10000
def ledgerx_kitDecimals : Nat := 18
inductive LedgerxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
