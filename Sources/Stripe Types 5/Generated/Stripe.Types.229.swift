public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_4

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionCancellationReason: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var options: [Stripe.PortalSubscriptionCancellationReason.Options]
        public var feedbackOptions: [Stripe.Expandable<Stripe.BillingFeedbackOption>]?

        public init(enabled: Bool, options: [Stripe.PortalSubscriptionCancellationReason.Options], feedbackOptions: [Stripe.Expandable<Stripe.BillingFeedbackOption>]? = nil) {
            self.enabled = enabled
            self.options = options
            self.feedbackOptions = feedbackOptions
        }
    }
}

extension Stripe.PortalSubscriptionCancellationReason.Options {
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

extension Stripe.PortalSubscriptionCancellationReason {
    public enum Options: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
