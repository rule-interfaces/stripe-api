public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceOrderItem: Hashable, Sendable, JSON.Coded {
        public var amount: Int64?
        public var currency: String?
        public var description: String?
        public var parent: String?
        public var quantity: Int64?
        public var type: String?

        public init(amount: Int64? = nil, currency: String? = nil, description: String? = nil, parent: String? = nil, quantity: Int64? = nil, type: String? = nil) {
            self.amount = amount
            self.currency = currency
            self.description = description
            self.parent = parent
            self.quantity = quantity
            self.type = type
        }
    }
}
