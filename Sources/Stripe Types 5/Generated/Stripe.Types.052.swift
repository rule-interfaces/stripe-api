public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCustomText: Hashable, Sendable, JSON.Coded {
        public var afterSubmit: Stripe.PaymentPagesCheckoutSessionCustomTextPosition?
        public var shippingAddress: Stripe.PaymentPagesCheckoutSessionCustomTextPosition?
        public var submit: Stripe.PaymentPagesCheckoutSessionCustomTextPosition?
        public var termsOfServiceAcceptance: Stripe.PaymentPagesCheckoutSessionCustomTextPosition?

        public init(
            afterSubmit: Stripe.PaymentPagesCheckoutSessionCustomTextPosition? = nil,
            shippingAddress: Stripe.PaymentPagesCheckoutSessionCustomTextPosition? = nil,
            submit: Stripe.PaymentPagesCheckoutSessionCustomTextPosition? = nil,
            termsOfServiceAcceptance: Stripe.PaymentPagesCheckoutSessionCustomTextPosition? = nil
        ) {
            self.afterSubmit = afterSubmit
            self.shippingAddress = shippingAddress
            self.submit = submit
            self.termsOfServiceAcceptance = termsOfServiceAcceptance
        }
    }
}
