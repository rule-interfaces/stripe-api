public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationAuthenticationExemption: Hashable, Sendable, JSON.Coded {
        public var claimedBy: Stripe.IssuingAuthorizationAuthenticationExemption.ClaimedBy
        public var type: Stripe.IssuingAuthorizationAuthenticationExemption.TypeValue

        public init(claimedBy: Stripe.IssuingAuthorizationAuthenticationExemption.ClaimedBy, type: Stripe.IssuingAuthorizationAuthenticationExemption.TypeValue) {
            self.claimedBy = claimedBy
            self.type = type
        }
    }
}

extension Stripe.IssuingAuthorizationAuthenticationExemption.ClaimedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acquirer": .acquirer
            case "issuer": .issuer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acquirer: "acquirer"
        case .issuer: "issuer"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationAuthenticationExemption.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low_value_transaction": .lowValueTransaction
            case "transaction_risk_analysis": .transactionRiskAnalysis
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lowValueTransaction: "low_value_transaction"
        case .transactionRiskAnalysis: "transaction_risk_analysis"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Stripe.IssuingAuthorizationAuthenticationExemption {
    public enum ClaimedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acquirer
        case issuer
        case other(String)
    }
}

extension Stripe.IssuingAuthorizationAuthenticationExemption {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lowValueTransaction
        case transactionRiskAnalysis
        case unknown
        case other(String)
    }
}
