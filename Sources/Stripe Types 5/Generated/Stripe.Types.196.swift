public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCustomFieldsDropdown: Hashable, Sendable, JSON.Coded {
        public var options: [Stripe.PaymentLinksResourceCustomFieldsDropdownOption]
        public var defaultValue: String?

        public init(options: [Stripe.PaymentLinksResourceCustomFieldsDropdownOption], defaultValue: String? = nil) {
            self.options = options
            self.defaultValue = defaultValue
        }
    }
}
