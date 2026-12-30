public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionCancel: Hashable, Sendable, JSON.Coded {
        public var cancellationReason: Stripe.PortalSubscriptionCancellationReason
        public var enabled: Bool
        public var mode: Stripe.PortalSubscriptionCancel.Mode
        public var prorationBehavior: Stripe.PortalSubscriptionCancel.ProrationBehavior

        public init(
            cancellationReason: Stripe.PortalSubscriptionCancellationReason,
            enabled: Bool,
            mode: Stripe.PortalSubscriptionCancel.Mode,
            prorationBehavior: Stripe.PortalSubscriptionCancel.ProrationBehavior
        ) {
            self.cancellationReason = cancellationReason
            self.enabled = enabled
            self.mode = mode
            self.prorationBehavior = prorationBehavior
        }
    }
}

extension Stripe.PortalSubscriptionCancel.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "at_period_end": .atPeriodEnd
            case "immediately": .immediately
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atPeriodEnd: "at_period_end"
        case .immediately: "immediately"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalSubscriptionCancel.ProrationBehavior {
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

extension Stripe.PortalSubscriptionCancel {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atPeriodEnd
        case immediately
        case other(String)
    }
}

extension Stripe.PortalSubscriptionCancel {
    public enum ProrationBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alwaysInvoice
        case createProrations
        case none
        case other(String)
    }
}
