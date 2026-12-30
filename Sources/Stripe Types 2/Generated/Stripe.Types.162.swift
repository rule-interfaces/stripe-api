public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionBrandingSettingsIcon: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.PaymentPagesCheckoutSessionBrandingSettingsIcon.TypeValue
        public var file: String?
        public var url: String?

        public init(type: Stripe.PaymentPagesCheckoutSessionBrandingSettingsIcon.TypeValue, file: String? = nil, url: String? = nil) {
            self.type = type
            self.file = file
            self.url = url
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionBrandingSettingsIcon.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionBrandingSettingsIcon {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case url
        case other(String)
    }
}
