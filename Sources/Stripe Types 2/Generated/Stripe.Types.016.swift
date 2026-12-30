public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionConsent: Hashable, Sendable, JSON.Coded {
        public var promotions: Stripe.PaymentPagesCheckoutSessionConsent.Promotions?
        public var termsOfService: String?

        public init(promotions: Stripe.PaymentPagesCheckoutSessionConsent.Promotions? = nil, termsOfService: String? = nil) {
            self.promotions = promotions
            self.termsOfService = termsOfService
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionConsent.Promotions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opt_in": .optIn
            case "opt_out": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optIn: "opt_in"
        case .optOut: "opt_out"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionConsent {
    public enum Promotions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}
