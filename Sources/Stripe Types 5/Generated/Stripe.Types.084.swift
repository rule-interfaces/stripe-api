public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourceCustomFields: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var label: Stripe.PaymentLinksResourceCustomFieldsLabel
        public var optional: Bool
        public var type: Stripe.PaymentLinksResourceCustomFields.TypeValue
        public var dropdown: Stripe.PaymentLinksResourceCustomFieldsDropdown?
        public var numeric: Stripe.PaymentLinksResourceCustomFieldsNumeric?
        public var text: Stripe.PaymentLinksResourceCustomFieldsText?

        public init(
            key: String,
            label: Stripe.PaymentLinksResourceCustomFieldsLabel,
            optional: Bool,
            type: Stripe.PaymentLinksResourceCustomFields.TypeValue,
            dropdown: Stripe.PaymentLinksResourceCustomFieldsDropdown? = nil,
            numeric: Stripe.PaymentLinksResourceCustomFieldsNumeric? = nil,
            text: Stripe.PaymentLinksResourceCustomFieldsText? = nil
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

extension Stripe.PaymentLinksResourceCustomFields.TypeValue {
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

extension Stripe.PaymentLinksResourceCustomFields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropdown
        case numeric
        case text
        case other(String)
    }
}
