public import JSON
public import JSON_Macros
public import Stripe_Types_1
public import Stripe_Types_2
public import Stripe_Types_5

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionItem: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var discounts: [Stripe.Expandable<Stripe.Discount>]
        public var id: String
        public var metadata: [String: String]
        public let object: Stripe.SubscriptionItem.Object
        public var price: Stripe.Price
        public var subscription: String
        public var billedUntil: Int64?
        public var billingThresholds: Stripe.SubscriptionItemBillingThresholds?
        public var currentPeriodEnd: Int64?
        public var currentPeriodStart: Int64?
        public var currentTrial: Stripe.SubscriptionsTrialsResourceCurrentTrial?
        public var quantity: Int64?
        public var taxRates: [Stripe.TaxRate]?

        public init(
            created: Int64,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            id: String,
            metadata: [String: String],
            price: Stripe.Price,
            subscription: String,
            billedUntil: Int64? = nil,
            billingThresholds: Stripe.SubscriptionItemBillingThresholds? = nil,
            currentPeriodEnd: Int64? = nil,
            currentPeriodStart: Int64? = nil,
            currentTrial: Stripe.SubscriptionsTrialsResourceCurrentTrial? = nil,
            quantity: Int64? = nil,
            taxRates: [Stripe.TaxRate]? = nil
        ) {
            self.created = created
            self.discounts = discounts
            self.id = id
            self.metadata = metadata
            self.price = price
            self.subscription = subscription
            self.billedUntil = billedUntil
            self.billingThresholds = billingThresholds
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.currentTrial = currentTrial
            self.quantity = quantity
            self.taxRates = taxRates
            self.object = .subscriptionItem
        }

        private init(
            created: Int64,
            discounts: [Stripe.Expandable<Stripe.Discount>],
            id: String,
            metadata: [String: String],
            object: Stripe.SubscriptionItem.Object,
            price: Stripe.Price,
            subscription: String,
            billedUntil: Int64?,
            billingThresholds: Stripe.SubscriptionItemBillingThresholds?,
            currentPeriodEnd: Int64?,
            currentPeriodStart: Int64?,
            currentTrial: Stripe.SubscriptionsTrialsResourceCurrentTrial?,
            quantity: Int64?,
            taxRates: [Stripe.TaxRate]?
        ) {
            self.created = created
            self.discounts = discounts
            self.id = id
            self.metadata = metadata
            self.object = object
            self.price = price
            self.subscription = subscription
            self.billedUntil = billedUntil
            self.billingThresholds = billingThresholds
            self.currentPeriodEnd = currentPeriodEnd
            self.currentPeriodStart = currentPeriodStart
            self.currentTrial = currentTrial
            self.quantity = quantity
            self.taxRates = taxRates
        }
    }
}

extension Stripe.SubscriptionItem.Object {
    public var description: String { rawValue }
}

extension Stripe.SubscriptionItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptionItem = "subscription_item"
    }
}
