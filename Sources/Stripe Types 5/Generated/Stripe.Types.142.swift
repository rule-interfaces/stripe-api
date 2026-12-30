public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsRevolutPay: Hashable, Sendable, JSON.Coded {
        public var funding: Stripe.RevolutPayUnderlyingPaymentMethodFundingDetails?
        public var transactionId: String?

        public init(funding: Stripe.RevolutPayUnderlyingPaymentMethodFundingDetails? = nil, transactionId: String? = nil) {
            self.funding = funding
            self.transactionId = transactionId
        }
    }
}
