public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceInboundAchToggleSettings: Hashable, Sendable, JSON.Coded {
        public var requested: Bool
        public var status: Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings.Status
        public var statusDetails: [Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails]

        public init(
            requested: Bool,
            status: Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings.Status,
            statusDetails: [Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails]
        ) {
            self.requested = requested
            self.status = status
            self.statusDetails = statusDetails
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "restricted": .restricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .restricted: "restricted"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case restricted
        case other(String)
    }
}
