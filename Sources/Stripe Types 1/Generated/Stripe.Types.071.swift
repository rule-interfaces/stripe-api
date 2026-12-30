public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuingAuthorizationMerchantData: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var categoryCode: String
        public var networkId: String
        public var city: String?
        public var country: String?
        public var name: String?
        public var postalCode: String?
        public var state: String?
        public var taxId: String?
        public var terminalId: String?
        public var url: String?

        public init(
            category: String,
            categoryCode: String,
            networkId: String,
            city: String? = nil,
            country: String? = nil,
            name: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            taxId: String? = nil,
            terminalId: String? = nil,
            url: String? = nil
        ) {
            self.category = category
            self.categoryCode = categoryCode
            self.networkId = networkId
            self.city = city
            self.country = country
            self.name = name
            self.postalCode = postalCode
            self.state = state
            self.taxId = taxId
            self.terminalId = terminalId
            self.url = url
        }
    }
}
