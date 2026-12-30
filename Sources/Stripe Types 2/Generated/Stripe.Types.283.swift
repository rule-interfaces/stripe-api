public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalDeployPlanDeployPlanResourceUninstallationStatusProgress: Hashable, Sendable, JSON.Coded {
        public var applied: Int64
        public var error: Int64
        public var pending: Int64
        public var served: Int64

        public init(applied: Int64, error: Int64, pending: Int64, served: Int64) {
            self.applied = applied
            self.error = error
            self.pending = pending
            self.served = served
        }
    }
}
