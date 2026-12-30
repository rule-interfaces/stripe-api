public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLinksResourcePaymentMethodReuseAgreement: Hashable, Sendable, JSON.Coded {
        public var position: Stripe.PaymentLinksResourcePaymentMethodReuseAgreement.Position

        public init(position: Stripe.PaymentLinksResourcePaymentMethodReuseAgreement.Position) {
            self.position = position
        }
    }
}

extension Stripe.PaymentLinksResourcePaymentMethodReuseAgreement.Position {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "hidden": .hidden
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .hidden: "hidden"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentLinksResourcePaymentMethodReuseAgreement {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case hidden
        case other(String)
    }
}
