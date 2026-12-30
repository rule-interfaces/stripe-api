public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWallet: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var applePay: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay?
        public var dynamicLast4: String?
        public var googlePay: JSON?
        public var link: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceLink?

        public init(
            type: String,
            applePay: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceApplePay? = nil,
            dynamicLast4: String? = nil,
            googlePay: JSON? = nil,
            link: Stripe.PaymentsPrimitivesPaymentRecordsResourcePaymentMethodCardDetailsResourceWalletResourceLink? = nil
        ) {
            self.type = type
            self.applePay = applePay
            self.dynamicLast4 = dynamicLast4
            self.googlePay = googlePay
            self.link = link
        }
    }
}
