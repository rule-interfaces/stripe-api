public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFutureRequirements: Hashable, Sendable, JSON.Coded {
        public var alternatives: [Stripe.AccountRequirementsAlternative]?
        public var currentDeadline: Int64?
        public var currentlyDue: [String]?
        public var disabledReason: Stripe.AccountFutureRequirements.DisabledReason?
        public var errors: [Stripe.AccountRequirementsError]?
        public var eventuallyDue: [String]?
        public var pastDue: [String]?
        public var pendingVerification: [String]?

        public init(
            alternatives: [Stripe.AccountRequirementsAlternative]? = nil,
            currentDeadline: Int64? = nil,
            currentlyDue: [String]? = nil,
            disabledReason: Stripe.AccountFutureRequirements.DisabledReason? = nil,
            errors: [Stripe.AccountRequirementsError]? = nil,
            eventuallyDue: [String]? = nil,
            pastDue: [String]? = nil,
            pendingVerification: [String]? = nil
        ) {
            self.alternatives = alternatives
            self.currentDeadline = currentDeadline
            self.currentlyDue = currentlyDue
            self.disabledReason = disabledReason
            self.errors = errors
            self.eventuallyDue = eventuallyDue
            self.pastDue = pastDue
            self.pendingVerification = pendingVerification
        }
    }
}

extension Stripe.AccountFutureRequirements.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "action_required.requested_capabilities": .actionRequiredRequestedCapabilities
            case "listed": .listed
            case "other": .other
            case "platform_paused": .platformPaused
            case "rejected.fraud": .rejectedFraud
            case "rejected.incomplete_verification": .rejectedIncompleteVerification
            case "rejected.listed": .rejectedListed
            case "rejected.other": .rejectedOther
            case "rejected.platform_fraud": .rejectedPlatformFraud
            case "rejected.platform_other": .rejectedPlatformOther
            case "rejected.platform_terms_of_service": .rejectedPlatformTermsOfService
            case "rejected.terms_of_service": .rejectedTermsOfService
            case "requirements.past_due": .requirementsPastDue
            case "requirements.pending_verification": .requirementsPendingVerification
            case "under_review": .underReview
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actionRequiredRequestedCapabilities: "action_required.requested_capabilities"
        case .listed: "listed"
        case .other: "other"
        case .platformPaused: "platform_paused"
        case .rejectedFraud: "rejected.fraud"
        case .rejectedIncompleteVerification: "rejected.incomplete_verification"
        case .rejectedListed: "rejected.listed"
        case .rejectedOther: "rejected.other"
        case .rejectedPlatformFraud: "rejected.platform_fraud"
        case .rejectedPlatformOther: "rejected.platform_other"
        case .rejectedPlatformTermsOfService: "rejected.platform_terms_of_service"
        case .rejectedTermsOfService: "rejected.terms_of_service"
        case .requirementsPastDue: "requirements.past_due"
        case .requirementsPendingVerification: "requirements.pending_verification"
        case .underReview: "under_review"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.AccountFutureRequirements {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionRequiredRequestedCapabilities
        case listed
        case other
        case platformPaused
        case rejectedFraud
        case rejectedIncompleteVerification
        case rejectedListed
        case rejectedOther
        case rejectedPlatformFraud
        case rejectedPlatformOther
        case rejectedPlatformTermsOfService
        case rejectedTermsOfService
        case requirementsPastDue
        case requirementsPendingVerification
        case underReview
        case otherValue(String)
    }
}
