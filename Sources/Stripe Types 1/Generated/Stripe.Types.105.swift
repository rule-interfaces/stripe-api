public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputePaymentMethodDetailsCard: Hashable, Sendable, JSON.Coded {
        public var brand: String
        public var caseType: Stripe.DisputePaymentMethodDetailsCard.CaseType
        public var network: String?
        public var networkReasonCode: String?

        public init(brand: String, caseType: Stripe.DisputePaymentMethodDetailsCard.CaseType, network: String? = nil, networkReasonCode: String? = nil) {
            self.brand = brand
            self.caseType = caseType
            self.network = network
            self.networkReasonCode = networkReasonCode
        }
    }
}

extension Stripe.DisputePaymentMethodDetailsCard.CaseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "chargeback": .chargeback
            case "compliance": .compliance
            case "inquiry": .inquiry
            case "resolution": .resolution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .chargeback: "chargeback"
        case .compliance: "compliance"
        case .inquiry: "inquiry"
        case .resolution: "resolution"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputePaymentMethodDetailsCard {
    public enum CaseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case chargeback
        case compliance
        case inquiry
        case resolution
        case other(String)
    }
}
