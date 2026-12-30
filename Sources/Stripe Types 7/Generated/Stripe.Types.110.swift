public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SepaDebitGeneratedFrom: Hashable, Sendable, JSON.Coded {
        public var charge: Stripe.Expandable<Stripe.Charge>?
        public var setupAttempt: Stripe.Expandable<Stripe.SetupAttempt>?

        public init(charge: Stripe.Expandable<Stripe.Charge>? = nil, setupAttempt: Stripe.Expandable<Stripe.SetupAttempt>? = nil) {
            self.charge = charge
            self.setupAttempt = setupAttempt
        }
    }
}
