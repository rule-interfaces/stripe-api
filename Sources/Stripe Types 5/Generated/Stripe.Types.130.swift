public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalSubscriptionUpdate: Hashable, Sendable, JSON.Coded {
        public var defaultAllowedUpdates: [Stripe.PortalSubscriptionUpdate.DefaultAllowedUpdates]
        public var enabled: Bool
        public var prorationBehavior: Stripe.PortalSubscriptionUpdate.ProrationBehavior
        public var scheduleAtPeriodEnd: Stripe.PortalResourceScheduleUpdateAtPeriodEnd
        public var billingCycleAnchor: Stripe.PortalSubscriptionUpdate.BillingCycleAnchor?
        public var products: [Stripe.PortalSubscriptionUpdateProduct]?
        public var trialUpdateBehavior: Stripe.PortalSubscriptionUpdate.TrialUpdateBehavior?

        public init(
            defaultAllowedUpdates: [Stripe.PortalSubscriptionUpdate.DefaultAllowedUpdates],
            enabled: Bool,
            prorationBehavior: Stripe.PortalSubscriptionUpdate.ProrationBehavior,
            scheduleAtPeriodEnd: Stripe.PortalResourceScheduleUpdateAtPeriodEnd,
            billingCycleAnchor: Stripe.PortalSubscriptionUpdate.BillingCycleAnchor? = nil,
            products: [Stripe.PortalSubscriptionUpdateProduct]? = nil,
            trialUpdateBehavior: Stripe.PortalSubscriptionUpdate.TrialUpdateBehavior? = nil
        ) {
            self.defaultAllowedUpdates = defaultAllowedUpdates
            self.enabled = enabled
            self.prorationBehavior = prorationBehavior
            self.scheduleAtPeriodEnd = scheduleAtPeriodEnd
            self.billingCycleAnchor = billingCycleAnchor
            self.products = products
            self.trialUpdateBehavior = trialUpdateBehavior
        }
    }
}

extension Stripe.PortalSubscriptionUpdate.BillingCycleAnchor {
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

extension Stripe.PortalSubscriptionUpdate.DefaultAllowedUpdates {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "price": .price
            case "promotion_code": .promotionCode
            case "quantity": .quantity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .price: "price"
        case .promotionCode: "promotion_code"
        case .quantity: "quantity"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalSubscriptionUpdate.ProrationBehavior {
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

extension Stripe.PortalSubscriptionUpdate.TrialUpdateBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue_trial": .continueTrial
            case "end_trial": .endTrial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .continueTrial: "continue_trial"
        case .endTrial: "end_trial"
        case .other(let value): value
        }
    }
}

extension Stripe.PortalSubscriptionUpdate {
    public enum BillingCycleAnchor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case now
        case unchanged
        case other(String)
    }
}

extension Stripe.PortalSubscriptionUpdate {
    public enum DefaultAllowedUpdates: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case price
        case promotionCode
        case quantity
        case other(String)
    }
}

extension Stripe.PortalSubscriptionUpdate {
    public enum ProrationBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alwaysInvoice
        case createProrations
        case none
        case other(String)
    }
}

extension Stripe.PortalSubscriptionUpdate {
    public enum TrialUpdateBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case continueTrial
        case endTrial
        case other(String)
    }
}
