public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountGroupMembership: Hashable, Sendable, JSON.Coded {
        public var paymentsPricing: String?

        public init(paymentsPricing: String? = nil) {
            self.paymentsPricing = paymentsPricing
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountTosAcceptance: Hashable, Sendable, JSON.Coded {
        public var date: Int64?
        public var ip: String?
        public var serviceAgreement: String?
        public var userAgent: String?

        public init(date: Int64? = nil, ip: String? = nil, serviceAgreement: String? = nil, userAgent: String? = nil) {
            self.date = date
            self.ip = ip
            self.serviceAgreement = serviceAgreement
            self.userAgent = userAgent
        }
    }
}
