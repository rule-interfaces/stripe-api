public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionBoleto: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Int64?
        public var hostedVoucherUrl: String?
        public var number: String?
        public var pdf: String?

        public init(expiresAt: Int64? = nil, hostedVoucherUrl: String? = nil, number: String? = nil, pdf: String? = nil) {
            self.expiresAt = expiresAt
            self.hostedVoucherUrl = hostedVoucherUrl
            self.number = number
            self.pdf = pdf
        }
    }
}
