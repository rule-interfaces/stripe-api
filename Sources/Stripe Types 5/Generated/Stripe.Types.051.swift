public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionCustomFields: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var label: Stripe.PaymentPagesCheckoutSessionCustomFieldsLabel
        public var optional: Bool
        public var type: Stripe.PaymentPagesCheckoutSessionCustomFields.TypeValue
        public var dropdown: Stripe.PaymentPagesCheckoutSessionCustomFieldsDropdown?
        public var numeric: Stripe.PaymentPagesCheckoutSessionCustomFieldsNumeric?
        public var text: Stripe.PaymentPagesCheckoutSessionCustomFieldsText?

        public init(
            key: String,
            label: Stripe.PaymentPagesCheckoutSessionCustomFieldsLabel,
            optional: Bool,
            type: Stripe.PaymentPagesCheckoutSessionCustomFields.TypeValue,
            dropdown: Stripe.PaymentPagesCheckoutSessionCustomFieldsDropdown? = nil,
            numeric: Stripe.PaymentPagesCheckoutSessionCustomFieldsNumeric? = nil,
            text: Stripe.PaymentPagesCheckoutSessionCustomFieldsText? = nil
        ) {
            self.key = key
            self.label = label
            self.optional = optional
            self.type = type
            self.dropdown = dropdown
            self.numeric = numeric
            self.text = text
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionCustomFields.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dropdown": .dropdown
            case "numeric": .numeric
            case "text": .text
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dropdown: "dropdown"
        case .numeric: "numeric"
        case .text: "text"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionCustomFields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropdown
        case numeric
        case text
        case other(String)
    }
}
