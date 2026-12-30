public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsFlow: Hashable, Sendable, JSON.Coded {
        public var afterCompletion: Stripe.PortalFlowsFlowAfterCompletion
        public var type: Stripe.PortalFlowsFlow.TypeValue
        public var customerUpdate: JSON?
        public var subscriptionCancel: Stripe.PortalFlowsFlowSubscriptionCancel?
        public var subscriptionPause: Stripe.PortalFlowsFlowSubscriptionPause?
        public var subscriptionUpdate: Stripe.PortalFlowsFlowSubscriptionUpdate?
        public var subscriptionUpdateConfirm: Stripe.PortalFlowsFlowSubscriptionUpdateConfirm?

        public init(
            afterCompletion: Stripe.PortalFlowsFlowAfterCompletion,
            type: Stripe.PortalFlowsFlow.TypeValue,
            customerUpdate: JSON? = nil,
            subscriptionCancel: Stripe.PortalFlowsFlowSubscriptionCancel? = nil,
            subscriptionPause: Stripe.PortalFlowsFlowSubscriptionPause? = nil,
            subscriptionUpdate: Stripe.PortalFlowsFlowSubscriptionUpdate? = nil,
            subscriptionUpdateConfirm: Stripe.PortalFlowsFlowSubscriptionUpdateConfirm? = nil
        ) {
            self.afterCompletion = afterCompletion
            self.type = type
            self.customerUpdate = customerUpdate
            self.subscriptionCancel = subscriptionCancel
            self.subscriptionPause = subscriptionPause
            self.subscriptionUpdate = subscriptionUpdate
            self.subscriptionUpdateConfirm = subscriptionUpdateConfirm
        }
    }
}

extension Stripe.PortalFlowsFlow.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer_update": .customerUpdate
            case "payment_method_update": .paymentMethodUpdate
            case "subscription_cancel": .subscriptionCancel
            case "subscription_pause": .subscriptionPause
            case "subscription_update": .subscriptionUpdate
            case "subscription_update_confirm": .subscriptionUpdateConfirm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerUpdate: "customer_update"
        case .paymentMethodUpdate: "payment_method_update"
        case .subscriptionCancel: "subscription_cancel"
        case .subscriptionPause: "subscription_pause"
        case .subscriptionUpdate: "subscription_update"
        case .subscriptionUpdateConfirm: "subscription_update_confirm"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalFlowsFlow {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerUpdate
        case paymentMethodUpdate
        case subscriptionCancel
        case subscriptionPause
        case subscriptionUpdate
        case subscriptionUpdateConfirm
        case other(String)
    }
}
