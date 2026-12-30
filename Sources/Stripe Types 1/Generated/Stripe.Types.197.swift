public import JSON
public import JSON_Macros

extension Stripe {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentIntentNextActionDisplayMultibancoDetails: Hashable, Sendable, JSON.Coded {
        public var entity: String?
        public var expiresAt: Int64?
        public var hostedVoucherUrl: String?
        public var reference: String?

        public init(entity: String? = nil, expiresAt: Int64? = nil, hostedVoucherUrl: String? = nil, reference: String? = nil) {
            self.entity = entity
            self.expiresAt = expiresAt
            self.hostedVoucherUrl = hostedVoucherUrl
            self.reference = reference
        }
    }
}
