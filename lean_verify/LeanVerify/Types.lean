-- Grounded in qmoosa-crosschain-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, contracts/src/MockERC20.sol, contracts/src/MockFeeToken.sol)
namespace LeanVerify
def qmoosa_crosschain_protocolUnitCostWei : Nat := 100000
def qmoosa_crosschain_protocolMaxCap : Nat := 10000
def qmoosa_crosschain_protocolDecimals : Nat := 18
inductive QmoosaCrosschainProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
