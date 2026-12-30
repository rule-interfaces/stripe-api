public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionBrandingSettings: Hashable, Sendable, JSON.Coded {
        public var backgroundColor: String
        public var borderStyle: Stripe.PaymentPagesCheckoutSessionBrandingSettings.BorderStyle
        public var buttonColor: String
        public var displayName: String
        public var fontFamily: String
        public var icon: Stripe.PaymentPagesCheckoutSessionBrandingSettingsIcon?
        public var logo: Stripe.PaymentPagesCheckoutSessionBrandingSettingsLogo?

        public init(
            backgroundColor: String,
            borderStyle: Stripe.PaymentPagesCheckoutSessionBrandingSettings.BorderStyle,
            buttonColor: String,
            displayName: String,
            fontFamily: String,
            icon: Stripe.PaymentPagesCheckoutSessionBrandingSettingsIcon? = nil,
            logo: Stripe.PaymentPagesCheckoutSessionBrandingSettingsLogo? = nil
        ) {
            self.backgroundColor = backgroundColor
            self.borderStyle = borderStyle
            self.buttonColor = buttonColor
            self.displayName = displayName
            self.fontFamily = fontFamily
            self.icon = icon
            self.logo = logo
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionBrandingSettings.BorderStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pill": .pill
            case "rectangular": .rectangular
            case "rounded": .rounded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pill: "pill"
        case .rectangular: "rectangular"
        case .rounded: "rounded"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionBrandingSettings {
    public enum BorderStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pill
        case rectangular
        case rounded
        case other(String)
    }
}
