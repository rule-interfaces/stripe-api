public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseScheduleResumeSettings: Hashable, Sendable, JSON.Coded {
        public var billingCycleAnchor: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.BillingCycleAnchor
        public var paymentBehavior: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.PaymentBehavior
        public var prorationBehavior: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.ProrationBehavior

        public init(
            billingCycleAnchor: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.BillingCycleAnchor,
            paymentBehavior: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.PaymentBehavior,
            prorationBehavior: Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.ProrationBehavior
        ) {
            self.billingCycleAnchor = billingCycleAnchor
            self.paymentBehavior = paymentBehavior
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.BillingCycleAnchor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "resume_at": .resumeAt
            case "unchanged": .unchanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resumeAt: "resume_at"
        case .unchanged: "unchanged"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.PaymentBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "resume_on_payment_attempt": .resumeOnPaymentAttempt
            case "resume_on_payment_success": .resumeOnPaymentSuccess
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .resumeOnPaymentAttempt: "resume_on_payment_attempt"
        case .resumeOnPaymentSuccess: "resume_on_payment_success"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings.ProrationBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "always_invoice": .alwaysInvoice
            case "create_prorations": .createProrations
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alwaysInvoice: "always_invoice"
        case .createProrations: "create_prorations"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings {
    public enum BillingCycleAnchor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resumeAt
        case unchanged
        case other(String)
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings {
    public enum PaymentBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case resumeOnPaymentAttempt
        case resumeOnPaymentSuccess
        case other(String)
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseScheduleResumeSettings {
    public enum ProrationBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alwaysInvoice
        case createProrations
        case none
        case other(String)
    }
}
