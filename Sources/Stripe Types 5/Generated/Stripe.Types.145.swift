public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCustomFieldsDropdown: Hashable, Sendable, JSON.Coded {
        public var options: [Stripe.PaymentPagesCheckoutSessionCustomFieldsOption]
        public var defaultValue: String?
        public var value: String?

        public init(options: [Stripe.PaymentPagesCheckoutSessionCustomFieldsOption], defaultValue: String? = nil, value: String? = nil) {
            self.options = options
            self.defaultValue = defaultValue
            self.value = value
        }
    }
}
