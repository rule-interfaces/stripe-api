public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesCheckoutSessionConsentCollection: Hashable, Sendable, JSON.Coded {
        public var paymentMethodReuseAgreement: Stripe.PaymentPagesCheckoutSessionPaymentMethodReuseAgreement?
        public var promotions: Stripe.PaymentPagesCheckoutSessionConsentCollection.Promotions?
        public var termsOfService: Stripe.PaymentPagesCheckoutSessionConsentCollection.TermsOfService?

        public init(
            paymentMethodReuseAgreement: Stripe.PaymentPagesCheckoutSessionPaymentMethodReuseAgreement? = nil,
            promotions: Stripe.PaymentPagesCheckoutSessionConsentCollection.Promotions? = nil,
            termsOfService: Stripe.PaymentPagesCheckoutSessionConsentCollection.TermsOfService? = nil
        ) {
            self.paymentMethodReuseAgreement = paymentMethodReuseAgreement
            self.promotions = promotions
            self.termsOfService = termsOfService
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionConsentCollection.Promotions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionConsentCollection.TermsOfService {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesCheckoutSessionConsentCollection {
    public enum Promotions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case none
        case other(String)
    }
}

extension Stripe.PaymentPagesCheckoutSessionConsentCollection {
    public enum TermsOfService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case required
        case other(String)
    }
}
