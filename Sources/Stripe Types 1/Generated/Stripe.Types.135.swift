public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutLinkWalletOptions: Hashable, Sendable, JSON.Coded {
        public var display: Stripe.CheckoutLinkWalletOptions.Display?

        public init(display: Stripe.CheckoutLinkWalletOptions.Display? = nil) {
            self.display = display
        }
    }
}

extension Stripe.CheckoutLinkWalletOptions.Display {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Stripe.CheckoutLinkWalletOptions {
    public enum Display: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case never
        case other(String)
    }
}
