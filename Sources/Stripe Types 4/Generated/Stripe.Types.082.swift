public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingCardWallets: Hashable, Sendable, JSON.Coded {
        public var applePay: Stripe.IssuingCardApplePay
        public var googlePay: Stripe.IssuingCardGooglePay
        public var primaryAccountIdentifier: String?

        public init(applePay: Stripe.IssuingCardApplePay, googlePay: Stripe.IssuingCardGooglePay, primaryAccountIdentifier: String? = nil) {
            self.applePay = applePay
            self.googlePay = googlePay
            self.primaryAccountIdentifier = primaryAccountIdentifier
        }
    }
}
