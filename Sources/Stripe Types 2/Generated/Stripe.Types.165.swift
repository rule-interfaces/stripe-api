public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCustomFieldsLabel: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.PaymentPagesCheckoutSessionCustomFieldsLabel.TypeValue
        public var custom: String?

        public init(custom: String? = nil) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: Stripe.PaymentPagesCheckoutSessionCustomFieldsLabel.TypeValue, custom: String?) {
            self.type = type
            self.custom = custom
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionCustomFieldsLabel.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.PaymentPagesCheckoutSessionCustomFieldsLabel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
