public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAlert: Hashable, Sendable, JSON.Coded {
        public let alertType: Stripe.BillingAlert.AlertType
        public var id: String
        public var livemode: Bool
        public let object: Stripe.BillingAlert.Object
        public var title: String
        public var status: Stripe.BillingAlert.Status?
        public var usageThreshold: Stripe.ThresholdsResourceUsageThresholdConfig?

        public init(id: String, livemode: Bool, title: String, status: Stripe.BillingAlert.Status? = nil, usageThreshold: Stripe.ThresholdsResourceUsageThresholdConfig? = nil) {
            self.id = id
            self.livemode = livemode
            self.title = title
            self.status = status
            self.usageThreshold = usageThreshold
            self.alertType = .usageThreshold
            self.object = .billingAlert
        }

        private init(
            alertType: Stripe.BillingAlert.AlertType,
            id: String,
            livemode: Bool,
            object: Stripe.BillingAlert.Object,
            title: String,
            status: Stripe.BillingAlert.Status?,
            usageThreshold: Stripe.ThresholdsResourceUsageThresholdConfig?
        ) {
            self.alertType = alertType
            self.id = id
            self.livemode = livemode
            self.object = object
            self.title = title
            self.status = status
            self.usageThreshold = usageThreshold
        }
    }
}

extension Stripe.BillingAlert.AlertType {
    public var description: String { rawValue }
}

extension Stripe.BillingAlert.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingAlert.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingAlert {
    public enum AlertType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usageThreshold = "usage_threshold"
    }
}

extension Stripe.BillingAlert {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingAlert = "billing.alert"
    }
}

extension Stripe.BillingAlert {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case inactive
        case other(String)
    }
}
