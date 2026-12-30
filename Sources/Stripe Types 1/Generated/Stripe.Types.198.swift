public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionDisplayOxxoDetails: Hashable, Sendable, JSON.Coded {
        public var expiresAfter: Int64?
        public var hostedVoucherUrl: String?
        public var number: String?

        public init(expiresAfter: Int64? = nil, hostedVoucherUrl: String? = nil, number: String? = nil) {
            self.expiresAfter = expiresAfter
            self.hostedVoucherUrl = hostedVoucherUrl
            self.number = number
        }
    }
}
