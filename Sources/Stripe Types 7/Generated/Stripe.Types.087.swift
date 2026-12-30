public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferData: Hashable, Sendable, JSON.Coded {
        public var destination: Stripe.Expandable<Stripe.Account>
        public var amount: Int64?
        public var description: String?
        public var metadata: [String: String]?
        public var paymentData: Stripe.PaymentData?

        public init(destination: Stripe.Expandable<Stripe.Account>, amount: Int64? = nil, description: String? = nil, metadata: [String: String]? = nil, paymentData: Stripe.PaymentData? = nil) {
            self.destination = destination
            self.amount = amount
            self.description = description
            self.metadata = metadata
            self.paymentData = paymentData
        }
    }
}
