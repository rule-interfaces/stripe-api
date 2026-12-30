public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomLogo: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var contentType: String?

        public init(url: String, contentType: String? = nil) {
            self.url = url
            self.contentType = contentType
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPrivatePaymentMethodsKlarnaDob: Hashable, Sendable, JSON.Coded {
        public var day: Int64?
        public var month: Int64?
        public var year: Int64?

        public init(day: Int64? = nil, month: Int64? = nil, year: Int64? = nil) {
            self.day = day
            self.month = month
            self.year = year
        }
    }
}
