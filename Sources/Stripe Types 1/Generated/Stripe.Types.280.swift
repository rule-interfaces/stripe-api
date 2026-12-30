public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardMandatePaymentMethodDetailsIndia: Hashable, Sendable, JSON.Coded {
        public var inactiveReason: Stripe.CardMandatePaymentMethodDetailsIndia.InactiveReason?

        public init(inactiveReason: Stripe.CardMandatePaymentMethodDetailsIndia.InactiveReason? = nil) {
            self.inactiveReason = inactiveReason
        }
    }
}

extension Stripe.CardMandatePaymentMethodDetailsIndia.InactiveReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "card_not_supported": .cardNotSupported
            case "currency_not_supported": .currencyNotSupported
            case "expired": .expired
            case "issuer_not_supported": .issuerNotSupported
            case "processing_error": .processingError
            case "undetermined": .undetermined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .cardNotSupported: "card_not_supported"
        case .currencyNotSupported: "currency_not_supported"
        case .expired: "expired"
        case .issuerNotSupported: "issuer_not_supported"
        case .processingError: "processing_error"
        case .undetermined: "undetermined"
        case .other(let value): value
        }
    }
}

extension Stripe.CardMandatePaymentMethodDetailsIndia {
    public enum InactiveReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case cardNotSupported
        case currencyNotSupported
        case expired
        case issuerNotSupported
        case processingError
        case undetermined
        case other(String)
    }
}
