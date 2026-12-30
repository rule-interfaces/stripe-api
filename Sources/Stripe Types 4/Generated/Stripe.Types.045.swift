public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountCapabilityFutureRequirements: Hashable, Sendable, JSON.Coded {
        public var currentlyDue: [String]
        public var errors: [Stripe.AccountRequirementsError]
        public var eventuallyDue: [String]
        public var pastDue: [String]
        public var pendingVerification: [String]
        public var alternatives: [Stripe.AccountRequirementsAlternative]?
        public var currentDeadline: Int64?
        public var disabledReason: Stripe.AccountCapabilityFutureRequirements.DisabledReason?

        public init(
            currentlyDue: [String],
            errors: [Stripe.AccountRequirementsError],
            eventuallyDue: [String],
            pastDue: [String],
            pendingVerification: [String],
            alternatives: [Stripe.AccountRequirementsAlternative]? = nil,
            currentDeadline: Int64? = nil,
            disabledReason: Stripe.AccountCapabilityFutureRequirements.DisabledReason? = nil
        ) {
            self.currentlyDue = currentlyDue
            self.errors = errors
            self.eventuallyDue = eventuallyDue
            self.pastDue = pastDue
            self.pendingVerification = pendingVerification
            self.alternatives = alternatives
            self.currentDeadline = currentDeadline
            self.disabledReason = disabledReason
        }
    }
}

extension Stripe.AccountCapabilityFutureRequirements.DisabledReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "other": .other
            case "paused.inactivity": .pausedInactivity
            case "pending.onboarding": .pendingOnboarding
            case "pending.review": .pendingReview
            case "platform_disabled": .platformDisabled
            case "platform_paused": .platformPaused
            case "rejected.inactivity": .rejectedInactivity
            case "rejected.other": .rejectedOther
            case "rejected.unsupported_business": .rejectedUnsupportedBusiness
            case "requirements.fields_needed": .requirementsFieldsNeeded
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "other"
        case .pausedInactivity: "paused.inactivity"
        case .pendingOnboarding: "pending.onboarding"
        case .pendingReview: "pending.review"
        case .platformDisabled: "platform_disabled"
        case .platformPaused: "platform_paused"
        case .rejectedInactivity: "rejected.inactivity"
        case .rejectedOther: "rejected.other"
        case .rejectedUnsupportedBusiness: "rejected.unsupported_business"
        case .requirementsFieldsNeeded: "requirements.fields_needed"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.AccountCapabilityFutureRequirements {
    public enum DisabledReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case pausedInactivity
        case pendingOnboarding
        case pendingReview
        case platformDisabled
        case platformPaused
        case rejectedInactivity
        case rejectedOther
        case rejectedUnsupportedBusiness
        case requirementsFieldsNeeded
        case otherValue(String)
    }
}
