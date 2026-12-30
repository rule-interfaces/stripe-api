public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSchedulesResourcePauseSchedulePauseSettings: Hashable, Sendable, JSON.Coded {
        public var billFor: Stripe.SubscriptionSchedulesResourcePauseScheduleBillFor
        public var invoicingBehavior: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.InvoicingBehavior
        public let type: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.TypeValue

        public init(billFor: Stripe.SubscriptionSchedulesResourcePauseScheduleBillFor, invoicingBehavior: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.InvoicingBehavior) {
            self.billFor = billFor
            self.invoicingBehavior = invoicingBehavior
            self.type = .subscription
        }

        private init(
            billFor: Stripe.SubscriptionSchedulesResourcePauseScheduleBillFor,
            invoicingBehavior: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.InvoicingBehavior,
            type: Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.TypeValue
        ) {
            self.billFor = billFor
            self.invoicingBehavior = invoicingBehavior
            self.type = type
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.InvoicingBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice": .invoice
            case "pending_invoice_item": .pendingInvoiceItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoice: "invoice"
        case .pendingInvoiceItem: "pending_invoice_item"
        case .other(let value): value
        }
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings {
    public enum InvoicingBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoice
        case pendingInvoiceItem
        case other(String)
    }
}

extension Stripe.SubscriptionSchedulesResourcePauseSchedulePauseSettings {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subscription
    }
}
