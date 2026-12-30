public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesPaymentsInvoicePaymentStatusTransitions: Hashable, Sendable, JSON.Coded {
        public var canceledAt: Int64?
        public var paidAt: Int64?

        public init(canceledAt: Int64? = nil, paidAt: Int64? = nil) {
            self.canceledAt = canceledAt
            self.paidAt = paidAt
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicingRule: Hashable, Sendable, JSON.Coded {
        public let type: Stripe.InvoicingRule.TypeValue

        public init() {
            self.type = .deferUntilCreditedItemsResolved
        }

        private init(type: Stripe.InvoicingRule.TypeValue) {
            self.type = type
        }
    }
}

extension Stripe.InvoicingRule.TypeValue {
    public var description: String { rawValue }
}

extension Stripe.InvoicingRule {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deferUntilCreditedItemsResolved = "defer_until_credited_items_resolved"
    }
}
