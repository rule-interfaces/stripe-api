public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreasuryFinancialAccountsResourceTogglesSettingStatusDetails: Hashable, Sendable, JSON.Coded {
        public var code: Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Code
        public var resolution: Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Resolution?
        public var restriction: Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Restriction?

        public init(
            code: Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Code,
            resolution: Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Resolution? = nil,
            restriction: Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Restriction? = nil
        ) {
            self.code = code
            self.resolution = resolution
            self.restriction = restriction
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "activating": .activating
            case "capability_not_requested": .capabilityNotRequested
            case "financial_account_closed": .financialAccountClosed
            case "rejected_other": .rejectedOther
            case "rejected_unsupported_business": .rejectedUnsupportedBusiness
            case "requirements_past_due": .requirementsPastDue
            case "requirements_pending_verification": .requirementsPendingVerification
            case "restricted_by_platform": .restrictedByPlatform
            case "restricted_other": .restrictedOther
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .activating: "activating"
        case .capabilityNotRequested: "capability_not_requested"
        case .financialAccountClosed: "financial_account_closed"
        case .rejectedOther: "rejected_other"
        case .rejectedUnsupportedBusiness: "rejected_unsupported_business"
        case .requirementsPastDue: "requirements_past_due"
        case .requirementsPendingVerification: "requirements_pending_verification"
        case .restrictedByPlatform: "restricted_by_platform"
        case .restrictedOther: "restricted_other"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Resolution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "contact_stripe": .contactStripe
            case "provide_information": .provideInformation
            case "remove_restriction": .removeRestriction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .contactStripe: "contact_stripe"
        case .provideInformation: "provide_information"
        case .removeRestriction: "remove_restriction"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails.Restriction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound_flows": .inboundFlows
            case "outbound_flows": .outboundFlows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inboundFlows: "inbound_flows"
        case .outboundFlows: "outbound_flows"
        case .other(let value): value
        }
    }
}

extension Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case activating
        case capabilityNotRequested
        case financialAccountClosed
        case rejectedOther
        case rejectedUnsupportedBusiness
        case requirementsPastDue
        case requirementsPendingVerification
        case restrictedByPlatform
        case restrictedOther
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails {
    public enum Resolution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case contactStripe
        case provideInformation
        case removeRestriction
        case other(String)
    }
}

extension Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails {
    public enum Restriction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inboundFlows
        case outboundFlows
        case other(String)
    }
}
