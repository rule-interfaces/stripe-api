public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonAdditionalTosAcceptances: Hashable, Sendable, JSON.Coded {
        public var account: Stripe.PersonAdditionalTosAcceptance?

        public init(account: Stripe.PersonAdditionalTosAcceptance? = nil) {
            self.account = account
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonFutureRequirements: Hashable, Sendable, JSON.Coded {
        public var currentlyDue: [String]
        public var errors: [Stripe.AccountRequirementsError]
        public var eventuallyDue: [String]
        public var pastDue: [String]
        public var pendingVerification: [String]
        public var alternatives: [Stripe.AccountRequirementsAlternative]?

        public init(
            currentlyDue: [String],
            errors: [Stripe.AccountRequirementsError],
            eventuallyDue: [String],
            pastDue: [String],
            pendingVerification: [String],
            alternatives: [Stripe.AccountRequirementsAlternative]? = nil
        ) {
            self.currentlyDue = currentlyDue
            self.errors = errors
            self.eventuallyDue = eventuallyDue
            self.pastDue = pastDue
            self.pendingVerification = pendingVerification
            self.alternatives = alternatives
        }
    }
}
