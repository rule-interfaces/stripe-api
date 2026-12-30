public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceTransferData: Hashable, Sendable, JSON.Coded {
        public var destination: Stripe.Expandable<Stripe.Account>
        public var amount: Int64?

        public init(destination: Stripe.Expandable<Stripe.Account>, amount: Int64? = nil) {
            self.destination = destination
            self.amount = amount
        }
    }
}
