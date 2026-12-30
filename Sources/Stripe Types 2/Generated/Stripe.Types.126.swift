public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsBlik: Hashable, Sendable, JSON.Coded {
        public var buyerId: String?

        public init(buyerId: String? = nil) {
            self.buyerId = buyerId
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodDetailsBoleto: Hashable, Sendable, JSON.Coded {
        public var taxId: String

        public init(taxId: String) {
            self.taxId = taxId
        }
    }
}
