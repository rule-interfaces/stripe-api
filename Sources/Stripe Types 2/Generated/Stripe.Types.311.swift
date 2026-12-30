public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalSellerProtection: Hashable, Sendable, JSON.Coded {
        public var status: Stripe.PaypalSellerProtection.Status
        public var disputeCategories: [Stripe.PaypalSellerProtection.DisputeCategories]?

        public init(status: Stripe.PaypalSellerProtection.Status, disputeCategories: [Stripe.PaypalSellerProtection.DisputeCategories]? = nil) {
            self.status = status
            self.disputeCategories = disputeCategories
        }
    }
}

extension Stripe.PaypalSellerProtection.DisputeCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fraudulent": .fraudulent
            case "product_not_received": .productNotReceived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fraudulent: "fraudulent"
        case .productNotReceived: "product_not_received"
        case .other(let value): value
        }
    }
}

extension Stripe.PaypalSellerProtection.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eligible": .eligible
            case "not_eligible": .notEligible
            case "partially_eligible": .partiallyEligible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eligible: "eligible"
        case .notEligible: "not_eligible"
        case .partiallyEligible: "partially_eligible"
        case .other(let value): value
        }
    }
}

extension Stripe.PaypalSellerProtection {
    public enum DisputeCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fraudulent
        case productNotReceived
        case other(String)
    }
}

extension Stripe.PaypalSellerProtection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eligible
        case notEligible
        case partiallyEligible
        case other(String)
    }
}
