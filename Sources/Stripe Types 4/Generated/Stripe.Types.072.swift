public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoiceItemParentsInvoiceItemParent: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent.TypeValue
        public var subscriptionDetails: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemSubscriptionParent?

        public init(subscriptionDetails: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemSubscriptionParent? = nil) {
            self.subscriptionDetails = subscriptionDetails
            self.type = .subscriptionDetails
        }

        private init(type: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent.TypeValue, subscriptionDetails: Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemSubscriptionParent?) {
            self.type = type
            self.subscriptionDetails = subscriptionDetails
        }
    }
}

extension Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.BillingBillResourceInvoiceItemParentsInvoiceItemParent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscriptionDetails = "subscription_details"
    }
}
