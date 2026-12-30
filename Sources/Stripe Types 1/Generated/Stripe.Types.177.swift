public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingTransactionReceiptData: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var quantity: Double?
        public var total: Int64?
        public var unitCost: Int64?

        public init(description: String? = nil, quantity: Double? = nil, total: Int64? = nil, unitCost: Int64? = nil) {
            self.description = description
            self.quantity = quantity
            self.total = total
            self.unitCost = unitCost
        }
    }
}
