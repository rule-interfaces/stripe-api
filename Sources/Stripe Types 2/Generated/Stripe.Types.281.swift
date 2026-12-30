public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlanDeployPlanResourceDeferredMandatoryUpdateConfiguration: Hashable, Sendable, JSON.Coded {
        public var mandatoryAt: Int64

        public init(mandatoryAt: Int64) {
            self.mandatoryAt = mandatoryAt
        }
    }
}
