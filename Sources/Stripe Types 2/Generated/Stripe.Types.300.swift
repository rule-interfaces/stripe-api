public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceClosedStatusDetails: Hashable, Sendable, JSON.Coded {
        public var reasons: [Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails.Reasons]

        public init(reasons: [Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails.Reasons]) {
            self.reasons = reasons
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails.Reasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "account_rejected": .accountRejected
            case "closed_by_platform": .closedByPlatform
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountRejected: "account_rejected"
        case .closedByPlatform: "closed_by_platform"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails {
    public enum Reasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountRejected
        case closedByPlatform
        case other
        case otherValue(String)
    }
}
