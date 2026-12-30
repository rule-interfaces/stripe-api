public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotesResourceTransferData: Hashable, Sendable, JSON.Coded {
        public var destination: Stripe.Expandable<Stripe.Account>
        public var amount: Int64?
        public var amountPercent: Double?

        public init(destination: Stripe.Expandable<Stripe.Account>, amount: Int64? = nil, amountPercent: Double? = nil) {
            self.destination = destination
            self.amount = amount
            self.amountPercent = amountPercent
        }
    }
}
