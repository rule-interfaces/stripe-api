public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalAccountRequirements: Hashable, Sendable, JSON.Coded {
        public var currentlyDue: [String]?
        public var errors: [Stripe.AccountRequirementsError]?
        public var pastDue: [String]?
        public var pendingVerification: [String]?

        public init(currentlyDue: [String]? = nil, errors: [Stripe.AccountRequirementsError]? = nil, pastDue: [String]? = nil, pendingVerification: [String]? = nil) {
            self.currentlyDue = currentlyDue
            self.errors = errors
            self.pastDue = pastDue
            self.pendingVerification = pendingVerification
        }
    }
}
