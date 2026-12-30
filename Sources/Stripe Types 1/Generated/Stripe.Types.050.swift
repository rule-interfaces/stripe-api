public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponAppliesTo: Hashable, Sendable, JSON.Coded {
        public var products: [String]

        public init(products: [String]) {
            self.products = products
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponCurrencyOption: Hashable, Sendable, JSON.Coded {
        public var amountOff: Int64

        public init(amountOff: Int64) {
            self.amountOff = amountOff
        }
    }
}
