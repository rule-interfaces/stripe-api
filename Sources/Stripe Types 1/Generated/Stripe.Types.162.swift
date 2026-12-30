public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItemThresholdReason: Hashable, Sendable, JSON.Coded {
        public var lineItemIds: [String]
        public var usageGte: Int64

        public init(lineItemIds: [String], usageGte: Int64) {
            self.lineItemIds = lineItemIds
            self.usageGte = usageGte
        }
    }
}
