public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsAmazonPay: Hashable, Sendable, JSON.Coded {
        public var funding: Stripe.AmazonPayUnderlyingPaymentMethodFundingDetails?
        public var transactionId: String?

        public init(funding: Stripe.AmazonPayUnderlyingPaymentMethodFundingDetails? = nil, transactionId: String? = nil) {
            self.funding = funding
            self.transactionId = transactionId
        }
    }
}
