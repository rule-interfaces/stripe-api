public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceThresholdReason: Hashable, Sendable, JSON.Coded {
        public var itemReasons: [Stripe.InvoiceItemThresholdReason]
        public var amountGte: Int64?

        public init(itemReasons: [Stripe.InvoiceItemThresholdReason], amountGte: Int64? = nil) {
            self.itemReasons = itemReasons
            self.amountGte = amountGte
        }
    }
}
