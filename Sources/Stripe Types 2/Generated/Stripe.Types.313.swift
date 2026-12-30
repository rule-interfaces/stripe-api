public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions: Hashable, Sendable, JSON.Coded {
        public var brandsBlocked: [Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions.BrandsBlocked]?
        public var fundingTypesBlocked: [Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions.FundingTypesBlocked]?

        public init(
            brandsBlocked: [Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions.BrandsBlocked]? = nil,
            fundingTypesBlocked: [Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions.FundingTypesBlocked]? = nil
        ) {
            self.brandsBlocked = brandsBlocked
            self.fundingTypesBlocked = fundingTypesBlocked
        }
    }
}

extension Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions.BrandsBlocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "american_express": .americanExpress
            case "discover_global_network": .discoverGlobalNetwork
            case "mastercard": .mastercard
            case "visa": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .americanExpress: "american_express"
        case .discoverGlobalNetwork: "discover_global_network"
        case .mastercard: "mastercard"
        case .visa: "visa"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions.FundingTypesBlocked {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "credit": .credit
            case "debit": .debit
            case "prepaid": .prepaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .credit: "credit"
        case .debit: "debit"
        case .prepaid: "prepaid"
        case .other(let value): value
        }
    }
}

extension Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions {
    public enum BrandsBlocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case americanExpress
        case discoverGlobalNetwork
        case mastercard
        case visa
        case other(String)
    }
}

extension Stripe.PaymentPagesPrivateCardPaymentMethodOptionsResourceRestrictions {
    public enum FundingTypesBlocked: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case credit
        case debit
        case prepaid
        case other(String)
    }
}
