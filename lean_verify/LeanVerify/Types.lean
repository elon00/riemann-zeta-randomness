-- Grounded in riemann-zeta-randomness (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def riemann_zeta_randomnessUnitCostWei : Nat := 100000
def riemann_zeta_randomnessMaxCap : Nat := 10000
def riemann_zeta_randomnessDecimals : Nat := 18
inductive RiemannZetaRandomnessErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
