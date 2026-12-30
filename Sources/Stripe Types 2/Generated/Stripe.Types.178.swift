public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionsResourceTrialSettingsEndBehavior: Hashable, Sendable, JSON.Coded {
        public var missingPaymentMethod: Stripe.SubscriptionsResourceTrialSettingsEndBehavior.MissingPaymentMethod
        public var billingCycleAnchor: Stripe.SubscriptionsResourceTrialSettingsEndBehavior.BillingCycleAnchor?

        public init(
            missingPaymentMethod: Stripe.SubscriptionsResourceTrialSettingsEndBehavior.MissingPaymentMethod,
            billingCycleAnchor: Stripe.SubscriptionsResourceTrialSettingsEndBehavior.BillingCycleAnchor? = nil
        ) {
            self.missingPaymentMethod = missingPaymentMethod
            self.billingCycleAnchor = billingCycleAnchor
        }
    }
}

extension Stripe.SubscriptionsResourceTrialSettingsEndBehavior.BillingCycleAnchor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "now": .now
            case "unchanged": .unchanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .now: "now"
        case .unchanged: "unchanged"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourceTrialSettingsEndBehavior.MissingPaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cancel": .cancel
            case "create_invoice": .createInvoice
            case "pause": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancel: "cancel"
        case .createInvoice: "create_invoice"
        case .pause: "pause"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionsResourceTrialSettingsEndBehavior {
    public enum BillingCycleAnchor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case now
        case unchanged
        case other(String)
    }
}

extension Stripe.SubscriptionsResourceTrialSettingsEndBehavior {
    public enum MissingPaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancel
        case createInvoice
        case pause
        case other(String)
    }
}
