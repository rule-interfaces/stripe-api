public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingFeedbackOption: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var livemode: Bool
        public let object: Stripe.BillingFeedbackOption.Object
        public var status: Stripe.BillingFeedbackOption.Status
        public var statusTransitions: Stripe.FeedbackOptionsStatusTransitions

        public init(description: String, id: String, livemode: Bool, status: Stripe.BillingFeedbackOption.Status, statusTransitions: Stripe.FeedbackOptionsStatusTransitions) {
            self.description = description
            self.id = id
            self.livemode = livemode
            self.status = status
            self.statusTransitions = statusTransitions
            self.object = .billingFeedbackOption
        }

        private init(
            description: String,
            id: String,
            livemode: Bool,
            object: Stripe.BillingFeedbackOption.Object,
            status: Stripe.BillingFeedbackOption.Status,
            statusTransitions: Stripe.FeedbackOptionsStatusTransitions
        ) {
            self.description = description
            self.id = id
            self.livemode = livemode
            self.object = object
            self.status = status
            self.statusTransitions = statusTransitions
        }
    }
}

extension Stripe.BillingFeedbackOption.Object {
    public var description: String { rawValue }
}

extension Stripe.BillingFeedbackOption.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingFeedbackOption {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingFeedbackOption = "billing.feedback_option"
    }
}

extension Stripe.BillingFeedbackOption {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}
