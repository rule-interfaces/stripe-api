public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBillResourceInvoicingParentsInvoiceParent: Hashable, Sendable, JSON.Coded {
        public var type: Stripe.BillingBillResourceInvoicingParentsInvoiceParent.TypeValue
        public var quoteDetails: Stripe.BillingBillResourceInvoicingParentsInvoiceQuoteParent?
        public var subscriptionDetails: Stripe.BillingBillResourceInvoicingParentsInvoiceSubscriptionParent?

        public init(
            type: Stripe.BillingBillResourceInvoicingParentsInvoiceParent.TypeValue,
            quoteDetails: Stripe.BillingBillResourceInvoicingParentsInvoiceQuoteParent? = nil,
            subscriptionDetails: Stripe.BillingBillResourceInvoicingParentsInvoiceSubscriptionParent? = nil
        ) {
            self.type = type
            self.quoteDetails = quoteDetails
            self.subscriptionDetails = subscriptionDetails
        }
    }
}

extension Stripe.BillingBillResourceInvoicingParentsInvoiceParent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "quote_details": .quoteDetails
            case "subscription_details": .subscriptionDetails
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .quoteDetails: "quote_details"
        case .subscriptionDetails: "subscription_details"
        case .other(let value): value
        }
    }
}

extension Stripe.BillingBillResourceInvoicingParentsInvoiceParent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case quoteDetails
        case subscriptionDetails
        case other(String)
    }
}
