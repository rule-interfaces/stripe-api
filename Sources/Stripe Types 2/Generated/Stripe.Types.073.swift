public import JSON
public import JSON_Macros
public import Stripe_Types_1

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductMarketingFeature: Hashable, Sendable, JSON.Coded {
        public var lossMessage: String?
        public var name: String?

        public init(lossMessage: String? = nil, name: String? = nil) {
            self.lossMessage = lossMessage
            self.name = name
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProductTaxDetailsResourceTaxDetails: Hashable, Sendable, JSON.Coded {
        public var performanceLocation: String?
        public var taxCode: String?

        public init(performanceLocation: String? = nil, taxCode: String? = nil) {
            self.performanceLocation = performanceLocation
            self.taxCode = taxCode
        }
    }
}
