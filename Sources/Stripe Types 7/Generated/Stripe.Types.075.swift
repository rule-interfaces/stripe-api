public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionTransferData: Hashable, Sendable, JSON.Coded {
        public var destination: Stripe.Expandable<Stripe.Account>
        public var amountPercent: Double?

        public init(destination: Stripe.Expandable<Stripe.Account>, amountPercent: Double? = nil) {
            self.destination = destination
            self.amountPercent = amountPercent
        }
    }
}
