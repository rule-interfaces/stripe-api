public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeFraudDetails: Hashable, Sendable, JSON.Coded {
        public var stripeReport: String?
        public var userReport: String?

        public init(stripeReport: String? = nil, userReport: String? = nil) {
            self.stripeReport = stripeReport
            self.userReport = userReport
        }
    }
}

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentFlowsPaymentIntentPresentmentDetails: Hashable, Sendable, JSON.Coded {
        public var presentmentAmount: Int64
        public var presentmentCurrency: String

        public init(presentmentAmount: Int64, presentmentCurrency: String) {
            self.presentmentAmount = presentmentAmount
            self.presentmentCurrency = presentmentCurrency
        }
    }
}
