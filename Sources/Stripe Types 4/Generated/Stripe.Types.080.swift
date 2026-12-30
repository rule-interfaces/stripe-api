public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardLifecycleControls: Hashable, Sendable, JSON.Coded {
        public var cancelAfter: Stripe.IssuingCardLifecycleConditions

        public init(cancelAfter: Stripe.IssuingCardLifecycleConditions) {
            self.cancelAfter = cancelAfter
        }
    }
}
