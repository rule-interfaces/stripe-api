public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCustomText: Hashable, Sendable, JSON.Coded {
        public var afterSubmit: Stripe.PaymentLinksResourceCustomTextPosition?
        public var shippingAddress: Stripe.PaymentLinksResourceCustomTextPosition?
        public var submit: Stripe.PaymentLinksResourceCustomTextPosition?
        public var termsOfServiceAcceptance: Stripe.PaymentLinksResourceCustomTextPosition?

        public init(
            afterSubmit: Stripe.PaymentLinksResourceCustomTextPosition? = nil,
            shippingAddress: Stripe.PaymentLinksResourceCustomTextPosition? = nil,
            submit: Stripe.PaymentLinksResourceCustomTextPosition? = nil,
            termsOfServiceAcceptance: Stripe.PaymentLinksResourceCustomTextPosition? = nil
        ) {
            self.afterSubmit = afterSubmit
            self.shippingAddress = shippingAddress
            self.submit = submit
            self.termsOfServiceAcceptance = termsOfServiceAcceptance
        }
    }
}
