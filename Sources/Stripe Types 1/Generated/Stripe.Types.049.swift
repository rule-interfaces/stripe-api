public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateRemovalsProductsPrice: Hashable, Sendable, JSON.Coded {
        public var amountFees: Int64
        public var amountSubtotal: Int64
        public var amountTotal: Int64

        public init(amountFees: Int64, amountSubtotal: Int64, amountTotal: Int64) {
            self.amountFees = amountFees
            self.amountSubtotal = amountSubtotal
            self.amountTotal = amountTotal
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClimateRemovalsLocation: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var latitude: Double?
        public var longitude: Double?
        public var region: String?

        public init(country: String, city: String? = nil, latitude: Double? = nil, longitude: Double? = nil, region: String? = nil) {
            self.country = country
            self.city = city
            self.latitude = latitude
            self.longitude = longitude
            self.region = region
        }
    }
}
