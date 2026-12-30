public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalFlowsSubscriptionUpdateConfirmItem: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var price: String?
        public var quantity: Int64?

        public init(id: String? = nil, price: String? = nil, quantity: Int64? = nil) {
            self.id = id
            self.price = price
            self.quantity = quantity
        }
    }
}
