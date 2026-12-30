public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEnhancedEligibilityVisaCompellingEvidence3: Hashable, Sendable, JSON.Coded {
        public var requiredActions: [Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3.RequiredActions]
        public var status: Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3.Status

        public init(requiredActions: [Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3.RequiredActions], status: Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3.Status) {
            self.requiredActions = requiredActions
            self.status = status
        }
    }
}

extension Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3.RequiredActions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing_customer_identifiers": .missingCustomerIdentifiers
            case "missing_disputed_transaction_description": .missingDisputedTransactionDescription
            case "missing_merchandise_or_services": .missingMerchandiseOrServices
            case "missing_prior_undisputed_transaction_description": .missingPriorUndisputedTransactionDescription
            case "missing_prior_undisputed_transactions": .missingPriorUndisputedTransactions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missingCustomerIdentifiers: "missing_customer_identifiers"
        case .missingDisputedTransactionDescription: "missing_disputed_transaction_description"
        case .missingMerchandiseOrServices: "missing_merchandise_or_services"
        case .missingPriorUndisputedTransactionDescription: "missing_prior_undisputed_transaction_description"
        case .missingPriorUndisputedTransactions: "missing_prior_undisputed_transactions"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_qualified": .notQualified
            case "qualified": .qualified
            case "requires_action": .requiresAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notQualified: "not_qualified"
        case .qualified: "qualified"
        case .requiresAction: "requires_action"
        case .other(let value): value
        }
    }
}

extension Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3 {
    public enum RequiredActions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missingCustomerIdentifiers
        case missingDisputedTransactionDescription
        case missingMerchandiseOrServices
        case missingPriorUndisputedTransactionDescription
        case missingPriorUndisputedTransactions
        case other(String)
    }
}

extension Stripe.DisputeEnhancedEligibilityVisaCompellingEvidence3 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notQualified
        case qualified
        case requiresAction
        case other(String)
    }
}
