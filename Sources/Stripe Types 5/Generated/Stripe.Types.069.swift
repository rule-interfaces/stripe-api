public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancellationDetails: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var feedback: Stripe.CancellationDetails.Feedback?
        public var feedbackOption: Stripe.Expandable<Stripe.BillingFeedbackOption>?
        public var reason: Stripe.CancellationDetails.Reason?

        public init(
            comment: String? = nil,
            feedback: Stripe.CancellationDetails.Feedback? = nil,
            feedbackOption: Stripe.Expandable<Stripe.BillingFeedbackOption>? = nil,
            reason: Stripe.CancellationDetails.Reason? = nil
        ) {
            self.comment = comment
            self.feedback = feedback
            self.feedbackOption = feedbackOption
            self.reason = reason
        }
    }
}

extension Stripe.CancellationDetails.Feedback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer_service": .customerService
            case "low_quality": .lowQuality
            case "missing_features": .missingFeatures
            case "other": .other
            case "switched_service": .switchedService
            case "too_complex": .tooComplex
            case "too_expensive": .tooExpensive
            case "unused": .unused
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerService: "customer_service"
        case .lowQuality: "low_quality"
        case .missingFeatures: "missing_features"
        case .other: "other"
        case .switchedService: "switched_service"
        case .tooComplex: "too_complex"
        case .tooExpensive: "too_expensive"
        case .unused: "unused"
        case .otherValue(let value): value
        }
    }
}

extension Stripe.CancellationDetails.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled_by_retention_policy": .canceledByRetentionPolicy
            case "cancellation_requested": .cancellationRequested
            case "payment_disputed": .paymentDisputed
            case "payment_failed": .paymentFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceledByRetentionPolicy: "canceled_by_retention_policy"
        case .cancellationRequested: "cancellation_requested"
        case .paymentDisputed: "payment_disputed"
        case .paymentFailed: "payment_failed"
        case .other(let value): value
        }
    }
}

extension Stripe.CancellationDetails {
    public enum Feedback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerService
        case lowQuality
        case missingFeatures
        case other
        case switchedService
        case tooComplex
        case tooExpensive
        case unused
        case otherValue(String)
    }
}

extension Stripe.CancellationDetails {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceledByRetentionPolicy
        case cancellationRequested
        case paymentDisputed
        case paymentFailed
        case other(String)
    }
}
